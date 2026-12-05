; NaL bootloader (под модель -mcmodel=small)
; Copyright c 2026 TheRealPchol

[BITS 16]
[ORG 0x7C00]

start:
    ; 1. Принудительно сбрасываем регистр CS в 0x0000 дальним прыжком
    jmp short init_segments
    nop

; --- BPB placeholder (bytes 3..61). mkfs.fat will fill it on the image. ---
; We keep the layout so our code starts at offset 62.
oem_name            db 'NAL_OS  '
bytes_per_sector    dw 512
sectors_per_cluster db 1
reserved_sectors    dw 192
fat_count           db 2
root_entries        dw 224
total_sectors16     dw 2880
media_type          db 0xF0
sectors_per_fat16   dw 9
sectors_per_track   dw 18
heads               dw 2
hidden_sectors      dd 0
total_sectors32     dd 0
drive_number        db 0
reserved_nt         db 0
boot_signature      db 0x29
volume_id           dd 0
volume_label        db 'NAL_OS     '
fs_type             db 'FAT16   '

init_segments:
    ; 2. Настраиваем все остальные сегменты и стек (делается один раз при старте)
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    ; 3. Сохраняем номер диска (теперь DS гарантированно равен 0x0000)
    mov [work_drive], dl

run:
    ; 4. Очищаем экран и выводим приветствие (сюда же вернемся после exit)
    call print_clear
    mov si, msg_hello
    call print_print

    ; 5. Читаем регион КОДА ядра (.text) в 0x1000:0x0000 (физ. адрес 0x10000).
    ;    Резервируем под код весь 64-КБ сегмент: LBA 1..128.  Читаем по
    ;    одному сектору, чтобы не зависеть от лимитов BIOS на мультисекторные
    ;    чтения и от пересечения дорожек.
    mov ax, 0x1000
    mov es, ax
    mov word [cur_lba], 1
    mov word [sectors_left], 128
    call load_sectors

    ; 6. Читаем регион ДАННЫХ ядра (.rodata, .data) в 0x2000:0x0000.
    ;    Линкер размещает данные со смещением 64 КБ (LBA 129).  .bss
    ;    обнуляется уже в kernel_entry.
    mov ax, 0x2000
    mov es, ax
    mov word [cur_lba], 129
    mov word [sectors_left], 32
    call load_sectors

    ; 7. Переключаем сегменты данных и стека на сегмент ядра (0x2000)
    call print_clear
    cli
    mov ax, 0x2000
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0xFFFE          ; Полные 64 КБ стека в верхней части сегмента 0x2000
    sti

    ; 8. Передаём номер загрузочного диска в DL и делаем дальний вызов ядра
    ;    (CS станет 0x1000).  work_drive лежит в сегменте 0, поэтому читаем
    ;    его через временный DS = 0x0000.
    push ds
    xor ax, ax
    mov ds, ax
    mov dl, [work_drive]
    pop ds
    call 0x1000:0x0000

    ; 9. Сюда вернемся после return (команда exit) из kernel_main:
    ;    Восстанавливаем нулевые сегменты и стек загрузчика перед новым циклом
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti
    jmp run

disk_error:
    ; На случай ошибки на шаге 6 возвращаем DS и ES в 0x0000, чтобы найти msg_disk_err
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    sti

    mov si, msg_disk_err
    call print_print

hang:
    hlt
    jmp hang

; ---------------------------------------------------------------------------
; load_sectors: читает [sectors_left] секторов начиная с LBA [cur_lba]
; в ES:0000, увеличивая ES на 0x20 (512 байт) после каждого сектора.
; Использует BIOS INT 13h AH=42h (LBA). Для совместимости с BIOS без
; расширений можно было бы fallback на CHS, но QEMU/современный BIOS ок.
; ---------------------------------------------------------------------------
load_sectors:
.loop:
    mov word [dap_sectors], 1
    mov word [dap_offset], 0
    mov word [dap_segment], es
    mov ax, [cur_lba]
    mov word [dap_lba], ax
    mov word [dap_lba+2], 0
    mov word [dap_lba+4], 0
    mov word [dap_lba+6], 0

    mov si, dap
    mov dl, [work_drive]
    mov ah, 0x42
    int 0x13
    jc disk_error

    inc word [cur_lba]
    mov ax, es
    add ax, 0x20            ; следующий сектор = +512 байт
    mov es, ax
    dec word [sectors_left]
    jnz .loop
    ret

; Подключаем функции вывода
%include "kernel/asm/print.asm"

; --- БЛОК ДАННЫХ ---
work_drive   db 0
cur_lba      dw 0
sectors_left dw 0
msg_hello    db 'Welcome to NotALinux!', 0x0D, 0x0A, 0
msg_disk_err db 'Disk read error!', 0x0D, 0x0A, 0

; Disk Address Packet for INT 13h AH=42h
align 2
dap:
    db 0x10             ; size
    db 0x00             ; reserved
dap_sectors:
    dw 0
dap_offset:
    dw 0
dap_segment:
    dw 0
dap_lba:
    dq 0

; Добиваем сектор до 510 байт и ставим загрузочную сигнатуру
times 510 - ($ - $$) db 0
dw 0xAA55
