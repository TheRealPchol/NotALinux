[BITS 16]

%ifndef ISR_ASM
%define ISR_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global isr_syscall_wrapper
    global far_str_copy
    extern kernel_syscall_handler
%endif

KERNEL_DATA_SEG equ 0x2000

section .data
    ; Адрес аппаратного кадра INT (IP/CS/FLAGS) в стеке вызывающего
    hw_frame_sp dw 0
    hw_frame_ss dw 0

section .text

; Прерывание 0x21: системные вызовы NotALinux.
; Регистры вызывающего сначала сохраняются в его стеке, затем копируются
; в стек ядра, чтобы C-обработчик работал с DS == SS == 0x2000.
isr_syscall_wrapper:
    cli

    push ds
    push es
    push bp
    push di
    push si
    push dx
    push cx
    push bx
    push ax

    ; SS:SP указывает на сохранённый AX в стеке вызывающего.
    ; Кадр INT (IP, CS, FLAGS) находится на 18 байт выше.
    mov ax, KERNEL_DATA_SEG
    mov ds, ax
    mov bp, sp
    add bp, 18
    mov [hw_frame_sp], bp
    mov [hw_frame_ss], ss

    ; Переключаемся на стек ядра (DS = SS = 0x2000)
    mov ss, ax
    mov sp, 0xFFFE

    ; Копируем 18 байт регистров из стека вызывающего в стек ядра
    mov bx, [ss:hw_frame_ss]
    mov si, [ss:hw_frame_sp]
    sub si, 18
    sub sp, 18
    mov di, sp
    mov es, ax              ; ES = 0x2000 (приёмник)
    mov ds, bx              ; DS = сегмент стека вызывающего (источник)
    cld
    mov cx, 18
    rep movsb

    mov ax, KERNEL_DATA_SEG
    mov ds, ax
    sti                     ; BIOS-вызовы в обработчике требуют прерываний
    push sp                 ; аргумент: registers_t *regs
    call kernel_syscall_handler
    add sp, 2
    cli

    ; Восстанавливаем все регистры из кадра ядра (включая изменённый SI)
    pop ax
    pop bx
    pop cx
    pop dx
    pop si
    pop di
    pop bp
    pop es
    pop ds

    ; Возвращаемся на стек вызывающего к его кадру INT (IP/CS/FLAGS)
    lss sp, [ss:hw_frame_sp]
    iret

; uint16_t far_str_copy(uint16_t src_seg, uint16_t src_off, char *dst,
;                       uint16_t max_len, uint8_t *terminated)
;
; Копирует строку из src_seg:src_off в буфер ядра dst (DS:DI), пока не
; встретится NUL или не будет скопировано max_len байт. *terminated = 1,
; если NUL найден. Возвращает новое смещение SI в сегменте src_seg
; (указывает на NUL либо на позицию после скопированного блока).
far_str_copy:
    push bp
    mov bp, sp
    push si
    push di
    push es
    push bx

    mov ax, [bp+4]          ; src_seg
    mov es, ax
    mov si, [bp+6]          ; src_off
    mov di, [bp+8]          ; dst
    mov cx, [bp+10]         ; max_len
    mov bx, [bp+12]         ; terminated
    mov byte [bx], 0

.loop:
    test cx, cx
    jz .done
    mov al, [es:si]
    test al, al
    jz .nul
    mov [di], al            ; DS:DI = буфер в сегменте данных ядра
    inc si
    inc di
    dec cx
    jmp .loop

.nul:
    mov byte [bx], 1
.done:
    mov ax, si
    pop bx
    pop di
    pop es
    pop si
    pop bp
    ret

%endif
