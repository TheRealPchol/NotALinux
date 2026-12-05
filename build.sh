#!/bin/bash
set -e

source config.sh

# Очищаем старые объектные файлы, чтобы не тянуть мусор
rm -rf "$BUILD_DIR/obj"
mkdir -p "$BUILD_DIR/obj"

# 1. Собираем загрузчик (ищет %include относительно папки src/)
nasm -f bin -I "$NASM_INC/" "$BOOT_ASM" -o "$BUILD_DIR/bootloader.bin"

# 2. Собираем asm-модули ядра в объектные файлы
nasm -f elf -I "$NASM_INC/" src/kernel/asm/kernel_entry.asm -o "$BUILD_DIR/obj/kernel_entry.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/print.asm -o "$BUILD_DIR/obj/print.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/readline.asm -o "$BUILD_DIR/obj/readline.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/apm.asm -o "$BUILD_DIR/obj/apm.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/keyboard.asm -o "$BUILD_DIR/obj/keyboard.o"
nasm -f elf -I "$NASM_INC/" src/kernel/asm/time.asm -o "$BUILD_DIR/obj/time.o"

# 3. Компилируем все .c файлы ядра и API
for src in $(find "$KERNEL_DIR" "$API_DIR" -name "*.c"); do
    obj="$BUILD_DIR/obj/$(basename "${src%.c}.o")"
    $CC $CFLAGS -c "$src" -o "$obj"
done

# 4. Линкуем ядро через GCC в ELF (без лимита 64 КБ, с поддержкой -lgcc)
$CC $LINK_FLAGS -nostartfiles -T linker.ld -e kernel_entry "$BUILD_DIR/obj/"*.o -lc -lgcc -o "$BUILD_DIR/kernel.elf"

# 5. Конвертируем ELF в плоский бинарный файл для записи на диск
ia16-elf-objcopy -O binary "$BUILD_DIR/kernel.elf" "$BUILD_DIR/kernel.bin"

KERNEL_SIZE=$(stat -c%s "$BUILD_DIR/kernel.bin")
KERNEL_SECTORS=$(( (KERNEL_SIZE + 511) / 512 ))
# 1 (boot) + 128 (code window) + 32 (data window) = 161 sectors minimum.
# Keep a margin for growth.
RESERVED_SECTORS=192

echo "Загрузчик: 512 байт (1 сектор)"
echo "Ядро: $KERNEL_SIZE байт ($KERNEL_SECTORS из $RESERVED_SECTORS зарезервированных секторов)"

if [ "$KERNEL_SECTORS" -ge "$RESERVED_SECTORS" ]; then
    echo "ОШИБКА: Ядро не помещается в зарезервированную область! Увеличьте RESERVED_SECTORS."
    exit 1
fi

# 6. Создаём образ 16 МБ (32768 секторов) и форматируем в FAT16 с резервом под ядро
# Загрузчик читает сектора через BIOS LBA (INT 13h AH=42h), геометрия не ограничена флоппи.
dd if=/dev/zero of="$BUILD_DIR/nal.img" bs=512 count=32768 status=none
mkfs.fat -F 16 -R "$RESERVED_SECTORS" -s 4 -n "NAL_OS" "$BUILD_DIR/nal.img" > /dev/null

# 7. Вшиваем загрузчик в сектор 0, не затирая BPB (байты 3..61)
dd if="$BUILD_DIR/bootloader.bin" of="$BUILD_DIR/nal.img" bs=1 count=3 conv=notrunc status=none
dd if="$BUILD_DIR/bootloader.bin" of="$BUILD_DIR/nal.img" bs=1 skip=62 seek=62 count=450 conv=notrunc status=none

# 8. Записываем ядро в зарезервированные сектора (начиная с сектора 1)
dd if="$BUILD_DIR/kernel.bin" of="$BUILD_DIR/nal.img" bs=512 seek=1 conv=notrunc status=none
