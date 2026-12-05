[BITS 16]

section .text
global kernel_entry
extern kernel_main
extern nal_boot_drive
extern __bss_start
extern __bss_end

; Точка входа ядра. Загрузчик передаёт управление на 0x1000:0x0000,
; поэтому эта функция должна находиться первой в сегменте кода.
; DS = ES = SS = 0x2000, DL = номер загрузочного диска.
kernel_entry:
    ; Обнуляем .bss (данные .data уже загружены загрузчиком).
    push ds
    pop es
    mov di, __bss_start
    mov cx, __bss_end
    sub cx, di
    jbe .bss_done
    xor ax, ax
    cld
    rep stosb
.bss_done:
    ; Запоминаем загрузочный диск для слоя diskio (FatFs).
    mov [nal_boot_drive], dl

    call kernel_main
    retf
