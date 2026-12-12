OUTPUT_FORMAT(elf32-i386)
ENTRY(_start)

SECTIONS
{
    /* Если runner.asm запускает программу с начала сегмента (CS:0000), оставьте 0x0000.
       Если как .COM файл (CS:0100), поменяйте на 0x0100. */
    . = 0x0000;

    .text : {
        *(.text.boot)
        *(.text.startup)
        *(.text*)
    }

    .rodata : {
        *(.rodata*)
    }

    .data : {
        *(.data*)
    }

    .bss : {
        *(.bss*)
        *(COMMON)
    }

    /DISCARD/ : {
        *(.comment)
        *(.note*)
        *(.eh_frame*)
    }
}
