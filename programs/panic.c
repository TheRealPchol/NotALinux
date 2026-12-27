#include "api.h"


ENTRY(void) {
    kernel_panic("USER_PANIC_CALL", "Kernel panic by a \"panic\" program");

}
