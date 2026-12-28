#include <stdint.h>

#define KERNEL_CODE_SEG 0x1000
#define SYSCALL_INT     0x21  

extern void isr_syscall_wrapper(void);

void set_interrupt_vector(uint8_t int_num, uint16_t segment, uint16_t offset) {
    uint16_t ivt_offset = int_num * 4;
    __asm__ volatile (
        "cli\n\t"
        "pushw %%es\n\t"
        "xorw %%ax, %%ax\n\t"
        "movw %%ax, %%es\n\t"          // ES = 0x0000 (таблица векторов прерываний)
        "movw %1, %%es:(%0)\n\t"       // Записываем offset
        "movw %2, %%es:2(%0)\n\t"      // Записываем segment (0x1000)
        "popw %%es\n\t"
        "sti\n\t"
        :
        : "r"(ivt_offset), "r"(offset), "r"(segment)
        : "ax", "memory"
    );
}

void init_syscalls(void) {
    set_interrupt_vector(SYSCALL_INT, KERNEL_CODE_SEG, (uint16_t)(uintptr_t)isr_syscall_wrapper);
}

