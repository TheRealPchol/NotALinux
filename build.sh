#!/bin/bash
set -e

source config.sh

has_flag() {
  local flag1="$1"
  local flag2="$2"
  shift 2

  for arg in "$@"; do
    if [[ "$arg" == "$flag1" || ( -n "$flag2" && "$arg" == "$flag2" ) ]]; then
      return 0
    fi
  done
  return 1
}


generate_nim_bindings() {
    if has_flag "--no-nim" "-n" "$@"; then
        return 0
    fi

    local opir="$HOME/.nimble/bin/opir"
    if ! command -v opir >/dev/null 2>&1 && [ ! -x "$opir" ]; then
        echo "Предупреждение: opir не найден, используется готовый libc/nim/api_bindings.nim"
        return 0
    fi
    export PATH="$HOME/.nimble/bin:$PATH"
    nim c --cpu:amd64 --os:linux --mm:refc -d:futharkRebuild -d:opirRebuild libc/nim/api.nim
    # Futhark добавляет неиспользуемый импорт std/os, несовместимый с --cpu:msp430
    sed -i '/^from std \/ os import parentDir$/d' libc/nim/api_bindings.nim
}

# Компилирует Nim-программу в C (build/source/nim/<name>.c), затем собирает
# и копирует её в образ диска через compile_and_copy.
nim_compile_and_copy() {
    if has_flag "--no-nim" "-n" "$@"; then
        return 0
    fi

    local src="$1"
    local name=$(basename "${src%.nim}")
    local c_file="$NIM_CACHE/${name}.c"

    mkdir -p "$NIM_CACHE"
    nim c -o:"$NIM_CACHE" "$src"
    cp "$NIM_CACHE/@m${name}.nim.c" "$c_file"
    compile_and_copy "$c_file" "$2"
}

compile_and_copy() {
    local src="$1"
    local name=$(basename "${src%.c}")
    local elf="$BUILD_DIR/app/${name}.elf"
    local bin="$BUILD_DIR/${name^^}.BIN"
    local nim_warn=""
    if [[ "$src" == "$NIM_CACHE/"* ]]; then
        nim_warn="-w"
    fi

    $CC $CFLAGS $nim_warn -I"$NIM_CACHE" -nostartfiles -Wl,--gc-sections -Wl,--no-warn-rwx-segments -T app_linker.ld -e _start \
        "$BUILD_DIR/app/start.o" \
        "$src" \
        "${API_OBJS[@]}" \
        "$BUILD_DIR/obj/print.o" \
        "$BUILD_DIR/obj/readline.o" \
        "$BUILD_DIR/obj/apm.o" \
        "$BUILD_DIR/obj/keyboard.o" \
        "$BUILD_DIR/obj/time.o" \
        "$BUILD_DIR/obj/runner_asm.o" \
        "$BUILD_DIR/obj/exceptions.o" \
        -lc -lgcc -o "$elf"

    ia16-elf-objcopy -O binary "$elf" "$bin"
    if [ -n "$2" ]; then
        local dir="${2%/}"
        mdir -i "$BUILD_DIR/nal.img" "::/$dir" >/dev/null 2>&1 || mmd -i "$BUILD_DIR/nal.img" "::/$dir"
        mcopy -o -i "$BUILD_DIR/nal.img" "$bin" "::/$2"
    else
        mcopy -o -i "$BUILD_DIR/nal.img" "$bin" ::/
    fi
    echo "Программа: ${name^^}.BIN ($(stat -c%s "$bin") байт)"
}

# Очищаем старые объектные файлы, чтобы не тянуть мусор
rm -rf "$BUILD_DIR/obj" "$BUILD_DIR/app"
mkdir -p "$BUILD_DIR/obj" "$BUILD_DIR/app" "$NIM_CACHE"

# 0. Обновляем автогенерируемые биндинги Nim из libc/api.h
generate_nim_bindings "$@"

# 1. Собираем загрузчик (ищет %include относительно папки src/)
nasm -f bin -I "$NASM_INC/" -DCODE_SECTORS="$CODE_SECTORS" -DDATA_SECTORS="$DATA_SECTORS" "$BOOT_ASM" -o "$BUILD_DIR/bootloader.bin"

# 2. Собираем asm-модули ядра в объектные файлы
nasm -f elf -I "$NASM_INC/" src/kernel/asm/kernel_entry.asm -o "$BUILD_DIR/obj/kernel_entry.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/print.asm -o "$BUILD_DIR/obj/print.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/readline.asm -o "$BUILD_DIR/obj/readline.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/apm.asm -o "$BUILD_DIR/obj/apm.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/keyboard.asm -o "$BUILD_DIR/obj/keyboard.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/time.asm -o "$BUILD_DIR/obj/time.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/runner.asm -o "$BUILD_DIR/obj/runner_asm.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/exceptions.asm -o "$BUILD_DIR/obj/exceptions.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/isr.asm -o "$BUILD_DIR/obj/isr.o"

# 2b. Стартовый stub пользовательских программ (вызывает main и делает retf)
nasm -f elf programs/start.asm -o "$BUILD_DIR/app/start.o"

# 3. Компилируем все .c файлы ядра и API
for src in $(find "$KERNEL_DIR" -name "*.c"); do
    obj="$BUILD_DIR/obj/$(basename "${src%.c}.o")"
    $CC $CFLAGS -c "$src" -o "$obj"
done

API_OBJS=()
for src in $(find "$API_DIR" -name "*.c"); do
    obj="$BUILD_DIR/obj/api_$(basename "${src%.c}.o")"
    $CC $CFLAGS -c "$src" -o "$obj"
    API_OBJS+=("$obj")
done

# 4. Линкуем ядро через GCC в ELF
$CC $LINK_FLAGS -nostartfiles -Wl,--no-warn-rwx-segments -T linker.ld -e kernel_entry "$BUILD_DIR/obj/"*.o -lc -lgcc -o "$BUILD_DIR/kernel.elf"

# 5. Конвертируем ELF в плоский бинарный файл для записи на диск
ia16-elf-objcopy -O binary "$BUILD_DIR/kernel.elf" "$BUILD_DIR/kernel.bin"

KERNEL_SIZE=$(stat -c%s "$BUILD_DIR/kernel.bin")
KERNEL_SECTORS=$(( (KERNEL_SIZE + 511) / 512 ))

# Достаём размер и адреса загрузки секций из ELF, чтобы проверить, что
# загрузчик с его CODE_SECTORS/DATA_SECTORS действительно покроет ядро.
elf_field() {
    ia16-elf-objdump -h "$BUILD_DIR/kernel.elf" | awk -v s="$1" -v f="$2" '
        $2 == s {
            if (f == "size") print $3;
            else if (f == "vma") print $4;
            else if (f == "lma") print $5;
            exit
        }'
}

TEXT_SIZE_H=$(elf_field .text size);     TEXT_LMA_H=$(elf_field .text lma)
RODATA_SIZE_H=$(elf_field .rodata size); RODATA_LMA_H=$(elf_field .rodata lma)
DATA_SIZE_H=$(elf_field .data size);     DATA_LMA_H=$(elf_field .data lma)
BSS_SIZE_H=$(elf_field .bss size);       BSS_VMA_H=$(elf_field .bss vma)

for v in "$TEXT_SIZE_H" "$TEXT_LMA_H" "$RODATA_SIZE_H" "$RODATA_LMA_H" \
         "$DATA_SIZE_H" "$DATA_LMA_H" "$BSS_SIZE_H" "$BSS_VMA_H"; do
    if [ -z "$v" ]; then
        echo "ОШИБКА: не удалось прочитать секции ядра из $BUILD_DIR/kernel.elf."
        exit 1
    fi
done

TEXT_SIZE=$((0x$TEXT_SIZE_H));     TEXT_LMA=$((0x$TEXT_LMA_H))
RODATA_SIZE=$((0x$RODATA_SIZE_H)); RODATA_LMA=$((0x$RODATA_LMA_H))
DATA_SIZE=$((0x$DATA_SIZE_H));     DATA_LMA=$((0x$DATA_LMA_H))
BSS_SIZE=$((0x$BSS_SIZE_H));       BSS_VMA=$((0x$BSS_VMA_H))

CODE_BASE=65536
CODE_BYTES=$((CODE_SECTORS * 512))
DATA_BASE=$((CODE_BASE + CODE_BYTES))
DATA_BYTES=$((DATA_SECTORS * 512))
TEXT_END=$((TEXT_LMA + TEXT_SIZE))
DATA_END=$((DATA_LMA + DATA_SIZE))
BSS_END=$((BSS_VMA + BSS_SIZE))

if [ "$TEXT_LMA" -ne "$CODE_BASE" ]; then
    echo "ОШИБКА: .text должен грузиться с 0x$(printf '%x' "$CODE_BASE")."
    exit 1
fi

if [ "$TEXT_END" -gt "$DATA_BASE" ]; then
    echo "ОШИБКА: .text ($TEXT_SIZE байт) не влезает в $CODE_SECTORS секторов кода."
    echo "        Увеличьте CODE_SECTORS в config.sh или уменьшите ядро."
    exit 1
fi

if [ "$RODATA_LMA" -ne "$DATA_BASE" ]; then
    echo "ОШИБКА: .rodata должен грузиться с 0x$(printf '%x' "$DATA_BASE") (сразу за кодом)."
    exit 1
fi

if [ "$DATA_END" -gt $((DATA_BASE + DATA_BYTES)) ]; then
    echo "ОШИБКА: .rodata+.data ($((RODATA_SIZE + DATA_SIZE)) байт) не влезают в $DATA_SECTORS секторов данных."
    echo "        Увеличьте DATA_SECTORS в config.sh."
    exit 1
fi

if [ "$BSS_END" -gt 65536 ]; then
    echo "ОШИБКА: .bss выходит за 64-КБ сегмент данных ($BSS_END > 0x10000)."
    exit 1
fi

if [ "$KERNEL_SECTORS" -gt "$RESERVED_SECTORS" ]; then
    echo "ОШИБКА: образ ядра ($KERNEL_SECTORS секторов) больше зарезервированной области ($RESERVED_SECTORS)."
    exit 1
fi

echo "Загрузчик: 512 байт (1 сектор)"
echo "Код: $TEXT_SIZE байт, данные: $((RODATA_SIZE + DATA_SIZE)) байт, .bss: $BSS_SIZE байт"
echo "Ядро: $KERNEL_SIZE байт ($KERNEL_SECTORS из $RESERVED_SECTORS зарезервированных секторов)"

# 6. Создаём образ 16 МБ (32768 секторов) и форматируем в FAT16 с резервом под ядро
dd if=/dev/zero of="$BUILD_DIR/nal.img" bs=512 count=32768 status=none
mkfs.fat -F 16 -R "$RESERVED_SECTORS" -s 4 -n "NAL_OS" "$BUILD_DIR/nal.img" > /dev/null

# 7. Вшиваем загрузчик в сектор 0, не затирая BPB (байты 3..61)
dd if="$BUILD_DIR/bootloader.bin" of="$BUILD_DIR/nal.img" bs=1 count=3 conv=notrunc status=none
dd if="$BUILD_DIR/bootloader.bin" of="$BUILD_DIR/nal.img" bs=1 skip=62 seek=62 count=450 conv=notrunc status=none

# 8. Записываем ядро в зарезервированные сектора (начиная с сектора 1)
dd if="$BUILD_DIR/kernel.bin" of="$BUILD_DIR/nal.img" bs=512 seek=1 conv=notrunc status=none

# 9. Компилируем и копируем пользовательские программы в образ диска
echo "Начало компиляции программ"
compile_and_copy "programs/hello.c"
compile_and_copy "programs/shell.c" "bin/"
compile_and_copy "programs/rand.c" "bin/"
compile_and_copy "programs/editor.c" "bin/"
nim_compile_and_copy "programs/hi_nim.nim" "bin/" "$@"
compile_and_copy "programs/panic.c" "bin/"
compile_and_copy "programs/crash.c" "bin/"
compile_and_copy "programs/cat.c" "bin/"
