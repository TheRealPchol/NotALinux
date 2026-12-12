#include "api.h"

extern void run_program(void *src, unsigned int len);

static uint8_t prog_buffer[24576];


int run(char *path) {
    if (!file_exists(path)) {
        return 5;
    }

    FIL file;
    UINT bytes_read = 0;

    FRESULT err = f_open(&file, path, FA_READ);
    if (err != FR_OK) {
        return (int)err;
    }

    err = f_read(&file, prog_buffer, sizeof(prog_buffer), &bytes_read);
    
    f_close(&file);

    if (err != FR_OK || bytes_read == 0) {
        return 1;
    }

    run_program(prog_buffer, (unsigned int)bytes_read);

    return 0;
}
