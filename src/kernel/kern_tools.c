#include "api.h"

char *get_prompt() {
    static char directory[84];
    directory[0] = '\0';
    FRESULT res = f_getcwd(directory, sizeof(directory) - 3);
    if (res != FR_OK || directory[0] == '\0') {
        return "nal> ";
    }
    strcat(directory, "> ");
    return directory;
}
