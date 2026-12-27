%ifndef EXCEPTIONS_ASM
%define EXCEPTIONS_ASM

[BITS 16]

%ifidn __OUTPUT_FORMAT__, elf
    global init_exceptions
    extern kernel_panic
%endif

section .data
    code_div0  db "DIVIDE_BY_ZERO", 0
    cause_div0 db "CPU exception INT 00h: Division by zero", 0

    code_ud    db "INVALID_OPCODE", 0
    cause_ud   db "CPU exception INT 06h: Undefined instruction", 0

    code_gpf   db "GENERAL_PROTECTION_FAULT", 0
    cause_gpf  db "CPU exception INT 0Dh: Segment limit exceeded", 0

section .text

; %1 = номер прерывания, %2 = stop_code, %3 = cause
%macro ISR_ERR 3
isr_%1:
    cli
    ; При сбое в пользовательской программе DS/ES/SS:SP могут указывать на её
    ; сегмент. Переключаемся на сегмент данных и стек ядра (0x2000).
    mov ax, 0x2000
    mov ss, ax
    mov sp, 0xFFFE
    mov ds, ax
    mov es, ax
    cld

    sti                     ; BIOS-вызовы внутри kernel_panic требуют прерываний
    push word %3            ; 2-й аргумент: const char* cause
    push word %2            ; 1-й аргумент: const char* stop_code
    call kernel_panic       ; Вызов функции kernel_panic(stop_code, cause)

    cli
    hlt
%endmacro

ISR_ERR 0,  code_div0, cause_div0   ; INT 00h
ISR_ERR 6,  code_ud,   cause_ud     ; INT 06h
ISR_ERR 13, code_gpf,  cause_gpf    ; INT 0Dh

init_exceptions:
    push es
    xor ax, ax
    mov es, ax              

    mov word [es:0x00], isr_0
    mov word [es:0x02], cs

    mov word [es:0x18], isr_6
    mov word [es:0x1A], cs

    mov word [es:0x34], isr_13
    mov word [es:0x36], cs

    pop es
    ret

%endif

