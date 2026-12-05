[BITS 16]


%ifndef KEYBOARD_ASM
%define KEYBOARD_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global keyboard_getch
%endif

keyboard_getch:
    mov ah, 0x00
    int 0x16
    ret

%endif