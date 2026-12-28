[BITS 16]

%ifndef PRINT_ASM
%define PRINT_ASM

; Экспортируем функции только при сборке в ELF (для C-ядра)
%ifidn __OUTPUT_FORMAT__, elf
    global print_print
    global print_clear
%endif

; Вывод строки, адрес которой передан в SI
; Вход: SI = указатель на null-terminated строку
print_print:
    push ax
    push bx
    push si

    cld
.loop:
    lodsb               ; Берём символ из [SI] в AL, SI++
    test al, al         ; Если 0 — конец строки
    jz .done
    cmp al, 0x0A        ; Перевод строки без возврата каретки?
    jne .putchar
    push ax
    mov al, 0x0D        ; Вставляем CR перед LF
    mov ah, 0x0E
    mov bh, 0x00
    mov bl, 0x0F
    int 0x10
    pop ax
.putchar:
    mov ah, 0x0E        ; Функция BIOS: телетайп
    mov bh, 0x00        ; Страница 0
    mov bl, 0x0F        ; Белый цвет
    int 0x10            ; Вывод символа
    jmp .loop
.done:
    pop si
    pop bx
    pop ax
    ret                 ; Обязательный возврат в главный файл!

; Очистка экрана
print_clear:
    push ax
    mov ax, 0x0003      ; Установка режима 80x25 очищает экран
    int 0x10
    pop ax
    ret

%endif