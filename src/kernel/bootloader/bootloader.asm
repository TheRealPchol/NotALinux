; NaL bootloader (под модель -mcmodel=small)
; Copyright c 2026 TheRealPchol

[BITS 16]
[ORG 0x7C00]

; Размеры областей ядра в секторах. Задаются из build.sh (config.sh),
; значения по умолчанию нужны только при отдельной сборке загрузчика.
%ifndef CODE_SECTORS
%define CODE_SECTORS 128
%endif
%ifndef DATA_SECTORS
%define DATA_SECTORS 32
%endif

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

    ; 4. Определяем, доступны ли расширения INT 13h (LBA), иначе берём CHS.
    call detect_disk_mode

run:
    ; 5. Очищаем экран и выводим приветствие (сюда же вернемся после exit)
    call print_clear
    mov si, msg_hello
    call print_print

    ; 6. Читаем регион КОДА ядра (.text) в 0x1000:0x0000 (физ. адрес 0x10000).
    ;    CODE_SECTORS покрывает весь 64-КБ сегмент под код.
    mov ax, 0x1000
    mov es, ax
    mov word [cur_lba], 1
    mov word [sectors_left], CODE_SECTORS
    call load_sectors

    ; 7. Читаем регион ДАННЫХ ядра (.rodata, .data) в 0x2000:0x0000.
    ;    Линкер размещает данные сразу за кодом (LBA = 1 + CODE_SECTORS).
    ;    .bss обнуляется уже в kernel_entry.
    mov ax, 0x2000
    mov es, ax
    mov word [cur_lba], 1 + CODE_SECTORS
    mov word [sectors_left], DATA_SECTORS
    call load_sectors

    ; 8. Переключаем сегменты данных и стека на сегмент ядра (0x2000)
    call print_clear
    cli
    mov ax, 0x2000
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0xFFFE          ; Полные 64 КБ стека в верхней части сегмента 0x2000
    sti

    ; 9. Передаём номер загрузочного диска в DL и делаем дальний вызов ядра
    ;    (CS станет 0x1000).  work_drive лежит в сегменте 0, поэтому читаем
    ;    его через временный DS = 0x0000.
    push ds
    xor ax, ax
    mov ds, ax
    mov dl, [work_drive]
    pop ds
    call 0x1000:0x0000

    ; 10. Сюда вернемся после return (команда exit) из kernel_main:
    ;     Восстанавливаем нулевые сегменты и стек загрузчика перед новым циклом
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti
    jmp run

disk_error:
    ; На случай ошибки чтения возвращаем DS и ES в 0x0000, чтобы найти msg_disk_err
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
; detect_disk_mode: проверяет наличие INT 13h Extensions (LBA). Если их нет,
; получает геометрию через INT 13h AH=08h и переключается на CHS.
; Заполняет use_lba, spt (секторов на дорожку) и geom_heads (число голов).
; ---------------------------------------------------------------------------
detect_disk_mode:
    mov byte [use_lba], 0

    mov dl, [work_drive]
    mov bx, 0x55AA
    mov ah, 0x41
    int 0x13
    jc .use_chs
    cmp bx, 0xAA55
    jne .use_chs

    mov byte [use_lba], 1
    ret

.use_chs:
    mov dl, [work_drive]
    mov ah, 0x08
    int 0x13
    jc disk_error

    and cl, 0x3F            ; CL[5:0] = секторов на дорожку
    xor ah, ah
    mov al, cl
    test ax, ax
    jz disk_error
    mov [spt], ax

    xor ah, ah
    mov al, dh              ; DH = максимальная голова (0-based)
    inc ax
    mov [geom_heads], ax
    ret

; ---------------------------------------------------------------------------
; load_sectors: читает [sectors_left] секторов начиная с LBA [cur_lba]
; в ES:0000, увеличивая ES на 0x20 (512 байт) после каждого сектора.
; Использует INT 13h AH=42h (LBA), а при отсутствии расширений — CHS.
; ---------------------------------------------------------------------------
load_sectors:
.loop:
    cmp byte [use_lba], 0
    je .chs

    ; --- Чтение сектора через LBA (INT 13h AH=42h) ---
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
    jmp .next

.chs:
    ; --- Чтение сектора через CHS (INT 13h AH=02h) ---
    ; LBA -> cylinder/head/sector, считая сектора с 1.
    mov ax, [cur_lba]
    xor dx, dx
    div word [spt]          ; AX = LBA / SPT, DX = номер сектора (0-based)
    inc dx
    mov bx, dx              ; BL = номер сектора (1-based)
    xor dx, dx
    div word [geom_heads]        ; AX = цилиндр, DX = голова

    mov cx, ax              ; CL = младший байт цилиндра, CH = старший
    mov al, ch
    and al, 0x03
    mov ah, cl              ; AH = младший байт цилиндра
    shl al, 6
    or al, bl               ; AL = сектор | старшие биты цилиндра
    mov ch, ah              ; CH = младший байт цилиндра
    mov cl, al              ; CL = сектор | старшие биты цилиндра

    mov dh, dl              ; DH = голова
    mov dl, [work_drive]
    xor bx, bx              ; ES:BX = буфер
    mov ax, 0x0201
    int 0x13
    jc disk_error

.next:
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
use_lba      db 0
spt          dw 0
geom_heads   dw 1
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
