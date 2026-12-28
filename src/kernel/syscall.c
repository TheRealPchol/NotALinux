#include <stdint.h>
#include "api.h"

typedef struct {
    uint16_t ax;
    uint16_t bx;
    uint16_t cx;
    uint16_t dx;
    uint16_t si;
    uint16_t di;
    uint16_t bp;
    uint16_t es;
    uint16_t ds;
} registers_t;

#define PRINT_CHUNK_SIZE 128

extern uint16_t far_str_copy(uint16_t src_seg, uint16_t src_off,
                             char *dst, uint16_t max_len,
                             uint8_t *terminated);

void kernel_syscall_handler(registers_t *regs) {
    uint8_t ah = (uint8_t)(regs->ax >> 8);   /* AH = номер функции */

    switch (ah) {
        case 0x01: { 
            char buf[PRINT_CHUNK_SIZE + 1];
            uint16_t off = regs->si;
            uint8_t terminated = 0;

            do {
                uint16_t next = far_str_copy(regs->ds, off, buf,
                                             PRINT_CHUNK_SIZE, &terminated);
                buf[(uint16_t)(next - off)] = '\0';
                print(buf);
                off = next;
            } while (!terminated);

            regs->si = off;  /* SI сдвинут к завершающему нулю */
            break;
        }
        case 0x05: {
            NEXTL;
        }
        default:
            break;
    }
}
