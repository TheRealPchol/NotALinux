[BITS 16]

%ifndef TIME_ASM
%define TIME_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global time_sleep
    global time_get_tick
%endif

time_sleep:
    ; Ожидаемое время в микросекундах должно уже лежать в CX:DX (старшее:младшее)
    mov ax, 8600h   ; AH = 86h (ожидание), AL = 0
    int 15h         ; Вызов прерывания BIOS
    ret

time_get_tick:
    push cx
    push dx

    xor ah, ah
    int 0x1A            ; Получаем тики в DX
    mov ax, dx          ; Переносим результат в AX

    test ax, ax
    jnz time_.done
    inc ax
time_.done:
    pop dx
    pop cx
    ret


%endif