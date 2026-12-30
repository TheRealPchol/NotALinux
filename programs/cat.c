#include "api.h"

ENTRY(void) {

    int argc = 0;
    char **args = getArgs(&argc);

    if (argc < 2) {
        print("usage: cat <filename>\r\n");
    }

    print("OKAK\rnenene\r\n");
    
}
