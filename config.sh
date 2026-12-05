BOOT_ASM="src/kernel/bootloader/bootloader.asm"
KERNEL_DIR="src/kernel"
NASM_INC="src"
API_DIR="libc"
BUILD_DIR="build"
OUT_IMG="$BUILD_DIR/nal.img"

CC="ia16-elf-gcc"
LD="ia16-elf-ld"

CFLAGS="-ffreestanding -Os -Wall -Wextra -mcmodel=small -I$KERNEL_DIR -I$API_DIR -I$API_DIR/fatfs -DNAL_VERSION=\"$(cat data/version)\""

