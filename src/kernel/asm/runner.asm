[BITS 16]

%ifndef RUNNER_ASM
%define RUNNER_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global run_program
%endif

; void run_program(void *src, unsigned int len)
;
; Копирует плоский бинарник программы в сегмент 0x3000:0000 и запускает
; его там. Программа слинкована с базой 0x0000 и рассчитана на то, что
; DS == SS == её сегмент (иначе компилятор ia16 читает аргументы стека
; через DS и получает мусор). Поэтому переключаем и стек, а после
; возврата восстанавливаем сегменты и стек ядра.
run_program:
    ; Сохраняем callee-saved регистры и сегменты ядра.
    push bp
    push bx
    push si
    push di
    push ds
    push es

    ; Аргументы лежат выше сохранённых 12 байт.
    mov bp, sp
    mov si, [bp+14]         ; src (смещение в сегменте данных ядра)
    mov cx, [bp+16]         ; len

    ; Запоминаем старые SS:SP, чтобы вернуться на стек ядра.
    mov dx, ss
    mov bx, sp

    ; Сегмент для программы = текущий DS + 0x1000.
    ; Ядро (DS=0x2000) грузит в 0x3000, программа в 0x3000 -> в 0x4000 и т.д.
    ; Так вызываемая программа не затирает вызывающую.
    mov ax, ds
    add ax, 0x1000
    mov es, ax

    ; rep movsb: DS:SI (вызывающий) -> ES:DI (сегмент программы).
    xor di, di
    cld
    rep movsb

    ; .bss программы не входит в плоский бинарник (NOBITS), поэтому
    ; обнуляем хвост сегмента от конца образа (DI = len) до области стека.
    mov cx, 0xFC00
    sub cx, di
    jbe .no_zero
    xor ax, ax
    rep stosb
.no_zero:

    ; Сегмент программы теперь в ES.
    mov ax, es

    ; Переключаем DS и SS на сегмент программы.
    cli
    mov ds, ax
    mov ss, ax
    mov sp, 0xFFFE
    sti

    ; Прячем адрес возврата к ядру на стек программы.
    push dx                 ; старый SS
    push bx                 ; старый SP

    ; Дальний переход на программу (CS:IP = ax:0x0000), оставляя на её
    ; стеке кадр возврата cs:.child_ret для команды retf в _start.
    push cs
    push .child_ret
    push ax
    push word 0
    retf

.child_ret:
    ; Программа вернулась - восстанавливаем стек и сегменты ядра.
    pop bx                  ; старый SP
    pop dx                  ; старый SS
    cli
    mov ss, dx
    mov sp, bx
    sti

    pop es
    pop ds
    pop di
    pop si
    pop bx
    pop bp
    ret

%endif
