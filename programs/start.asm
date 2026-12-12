[BITS 16]

section .text.boot
global _start
extern main

_start:
    call main
    retf
