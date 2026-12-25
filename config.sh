BOOT_ASM="src/kernel/bootloader/bootloader.asm"
KERNEL_DIR="src/kernel"
NASM_INC="src"
API_DIR="libc"
BUILD_DIR="build"
NIM_CACHE="$BUILD_DIR/source/nim"
OUT_IMG="$BUILD_DIR/nal.img"

CC="ia16-elf-gcc"
LD="ia16-elf-ld"

# Области ядра, которые загрузчик читает с диска (в секторах по 512 байт).
# Код грузится в сегмент 0x1000, данные — в 0x2000 (сразу за кодом).
CODE_SECTORS=128
DATA_SECTORS=32
RESERVED_SECTORS=192

CFLAGS="-ffreestanding -Os -ffunction-sections -fdata-sections -Wall -Wextra -mcmodel=small -I$KERNEL_DIR -I$API_DIR -I$API_DIR/fatfs -DNAL_VERSION=\"$(cat data/version)\""

