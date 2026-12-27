[BITS 16]


%ifndef KEYBOARD_ASM
%define KEYBOARD_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global keyboard_getch
    global keyboard_key_ready
%endif

keyboard_getch:
    mov ah, 0x00
    int 0x16
    ret

; Возвращает AX=1, если в буфере BIOS есть нажатая клавиша, иначе AX=0
keyboard_key_ready:
    mov ah, 0x01
    int 0x16
    jz .no_key          ; ZF=1: буфер пуст
    mov ax, 1
    ret
.no_key:
    xor ax, ax
    ret

%endif