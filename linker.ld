OUTPUT_FORMAT(elf32-i386)
ENTRY(kernel_entry)

SECTIONS
{
    /* Код начинается с 0x0000 в сегменте 0x1000 (физ. адрес 0x10000) */
    . = 0x0000;
    .text : AT(0x10000) {
        *kernel_entry.o(.text*)
        *(.text*)
    }

    /* Данные начинаются с 0x0000 в сегменте 0x2000 (физ. адрес 0x20000) */
    . = 0x0000;
    .rodata : AT(0x20000) {
        *(.rodata*)
    }

    .data : {
        *(.data*)
    }

    .bss : {
        __bss_start = .;
        *(.bss*)
        *(COMMON)
        __bss_end = .;
    }

    /DISCARD/ : {
        *(.comment)
        *(.note*)
        *(.eh_frame)
    }
}
