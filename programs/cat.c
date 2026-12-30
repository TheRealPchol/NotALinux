#include "api.h"

#define CAT_BUF_SIZE 8192

static void print_chunk(char *buf, unsigned int len) {
    unsigned int pos = 0;

    while (pos < len) {
        unsigned int end = pos;
        while (end < len && buf[end] != '\0') {
            end++;
        }
        if (end > pos) {
            char saved = buf[end];
            buf[end] = '\0';
            print(buf + pos);
            buf[end] = saved;
        }
        pos = end + 1;
    }
}

static void cat_file(const char *path) {
    static char buf[CAT_BUF_SIZE + 1];
    FIL fil;
    FRESULT fr;
    UINT br;

    if (!file_exists(path)) {
        print("cat: file not found: ");
        print(path);
        NEXTL;
        return;
    }

    fr = f_open(&fil, path, FA_READ);
    if (fr != FR_OK) {
        print("cat: open error ");
        print_uint((unsigned int)fr);
        print(": ");
        print(path);
        NEXTL;
        return;
    }

    do {
        br = 0;
        fr = f_read(&fil, buf, CAT_BUF_SIZE, &br);
        if (fr != FR_OK) {
            print("cat: read error ");
            print_uint((unsigned int)fr);
            NEXTL;
            break;
        }
        print_chunk(buf, (unsigned int)br);
    } while (br > 0);

    f_close(&fil);
}

ENTRY(void) {
    int argc = 0;
    char **args = getArgs(&argc);

    if (argc < 2) {
        print("usage: cat <filename>\r\n");
        return;
    }

    if (mount_drive("") != 0) {
        print("cat: mount failed\r\n");
        return;
    }

    for (int i = 1; i < argc; i++) {
        if (args[i] != NULL) {
            cat_file(args[i]);
        }
    }
}
