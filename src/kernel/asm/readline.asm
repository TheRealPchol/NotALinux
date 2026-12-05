[BITS 16]

; Вход: DI = адрес буфера для записи строки
;       CX = максимальная длина буфера (включая завершающий 0)

%ifndef READLINE_ASM
%define READLINE_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global readline_readline 
%endif

readline_readline:
    push ax
    push bx
    push cx
    push di

    dec cx              ; оставляем 1 байт под нуль-терминатор
    xor bx, bx          ; BX = счётчик введённых символов

readline_.loop:
    mov ah, 0x00        ; ждём нажатия клавиши
    int 0x16

    cmp al, 0x0D        ; нажат Enter (Carriage Return)?
    je readline_.done

    cmp al, 0x08        ; нажат Backspace?
    je readline_.backspace

    cmp al, 0x20        ; игнорируем остальные управляющие символы (ASCII < 32)
    jb readline_.loop

    cmp bx, cx          ; буфер заполнен?
    jae readline_.loop           ; если да — игнорируем ввод, ждём Enter или Backspace

    ; Сохраняем символ в буфер
    mov [di], al
    inc di
    inc bx

    ; Выводим символ на экран (эхо)
    mov ah, 0x0E
    int 0x10
    jmp readline_.loop

readline_.backspace:
    test bx, bx         ; если строка пустая — нечего стирать
    jz readline_.loop

    dec di              ; откатываем указатель буфера
    dec bx              ; уменьшаем счётчик длины

    ; Стираем символ на экране: шаг назад -> пробел -> шаг назад
    mov ah, 0x0E
    mov al, 0x08        ; курсор влево
    int 0x10
    mov al, ' '         ; затираем символ пробелом
    int 0x10
    mov al, 0x08        ; возвращаем курсор влево
    int 0x10
    jmp readline_.loop

readline_.done:
    mov byte [di], 0    ; закрываем строку нулём (ASCIIZ)

    ; Переводим строку на экране (CR + LF)
    mov ah, 0x0E
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10

    pop di
    pop cx
    pop bx
    pop ax
    ret

%endif