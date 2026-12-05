[BITS 16]

%ifndef APM_ASM
%define APM_ASM

%ifidn __OUTPUT_FORMAT__, elf
    global apm_shutdown
    global apm_reboot
%endif

; Инициализация APM (возвращает CF = 0 при успехе, CF = 1 при ошибке)

apm_check:
    mov ax, 5300h           ; Проверка наличия APM
    xor bx, bx
    int 15h
    jc apm_fail

    mov ax, 5301h           ; Подключение к интерфейсу реального режима
    xor bx, bx
    int 15h
    jc apm_fail

    mov ax, 530Eh           ; Установка версии драйвера APM 1.2
    xor bx, bx
    mov cx, 0102h
    int 15h
    jc apm_fail

    clc
    ret

apm_fail:
    stc
    ret

; Выключение ПК (APM + резервные порты ACPI)
apm_shutdown:
    call apm_check
    jc apm_acpi

    mov ax, 5307h           ; Перевод всех устройств в состояние Off
    mov bx, 0001h
    mov cx, 0003h
    int 15h

apm_acpi:
    ; QEMU (новые версии)
    mov dx, 0x0604
    mov ax, 0x2000
    out dx, ax

    ; QEMU (старые версии) / Bochs
    mov dx, 0xB004
    mov ax, 0x2000
    out dx, ax

    ; VirtualBox
    mov dx, 0x4004
    mov ax, 0x3400
    out dx, ax

    mov si, apm_errshutdown
    jmp apm_error

; Перезагрузка ПК (оптимальный каскад: PS/2 -> PCI -> BIOS)
apm_reboot:
    cli                     ; Отключаем прерывания

    ; 1. Контроллер клавиатуры PS/2 (8042)
apm_kbdwait:
    in al, 0x64
    test al, 0x02
    jnz apm_kbdwait

    mov al, 0xFE            ; Сигнал CPU Reset
    out 0x64, al

    mov cx, 0xFFFF
apm_kbddelay:
    loop apm_kbddelay

    ; 2. Порт сброса чипсета PCI (0xCF9)
    mov dx, 0x0CF9
    mov al, 0x02
    out dx, al
    mov al, 0x06            ; Полный системный сброс
    out dx, al

    mov cx, 0xFFFF
apm_pcidelay:
    loop apm_pcidelay

    ; 3. Прыжок на вектор сброса BIOS (Warm Boot)
    mov ax, 0x0040
    mov ds, ax
    mov word [0x0072], 0x1234
    jmp 0xFFFF:0x0000

    sti
    mov si, apm_errreboot
    jmp apm_error

; Вывод сообщения об ошибке
apm_error:
    push ds

    call print_print

    pop ds
    ret

extern print_print

section .data
    apm_errshutdown db "Error: Failed to shutdown system.", 0x0D, 0x0A, 0
    apm_errreboot   db "Error: Failed to reboot system.", 0x0D, 0x0A, 0

%endif
