[BITS 16]
[ORG 0x8000]       

start:
    mov ah, 0x01    
    mov si, msg    
    int 0x21      

    mov ah, 0x05 
    int 0x21

    ret         

msg db 'Hello, World!', 0

