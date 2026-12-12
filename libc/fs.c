#include "api.h"

int list_directory(const char* path, char (*list)[MAX_LINE_LEN]) {
    DIR dir;
    FILINFO fno;
    FRESULT res;
    char target_path[256];
    int count = 0;

    if (list == NULL) return 1;

    target_path[0] = '\0';
    list[0][0] = '\0';

    if (path == NULL || path[0] == '\0') {
        res = f_getcwd(target_path, sizeof(target_path));
        if (res != FR_OK) return 1;
    } else {
        strcat(target_path, path);
    }

    res = f_opendir(&dir, target_path);
    if (res != FR_OK) return 1;

    while (count < MAX_ITEMS - 1) {
        res = f_readdir(&dir, &fno);
        if (res != FR_OK) {
            f_closedir(&dir);
            return 1;
        }
        if (fno.fname[0] == '\0') break;

        char ext[32];
        ext[0] = '\0';
        const char* dot = strrchr(fno.fname, '.');
        if (dot != NULL && dot != fno.fname && *(dot + 1) != '\0') {
            strcat(ext, dot + 1);
        }

        char tag[36];
        tag[0] = '\0';
        if (fno.fattrib & AM_DIR) {
            strcat(tag, "<DIR>");
        } else if (ext[0] != '\0') {
            strcat(tag, "<");
            strcat(tag, ext);
            strcat(tag, ">");
        } else {
            strcat(tag, "<FILE>");
        }

        char size_str[20];
        unsigned long val = (fno.fattrib & AM_DIR) ? 0 : (unsigned long)fno.fsize;
        if (val == 0) {
            size_str[0] = '0';
            size_str[1] = '\0';
        } else {
            char tmp[20];
            int i = 0, j = 0;
            while (val > 0) {
                tmp[i++] = (char)('0' + (val % 10));
                val /= 10;
            }
            while (i > 0) {
                size_str[j++] = tmp[--i];
            }
            size_str[j] = '\0';
        }

        list[count][0] = '\0';

        strcat(list[count], fno.fname);
        if (fno.fattrib & AM_DIR) {
            strcat(list[count], "/");
        }

        strcat(list[count], "    ");
        strcat(list[count], ext);
        strcat(list[count], "    ");
        strcat(list[count], tag);
        strcat(list[count], "    ");
        strcat(list[count], size_str);
        strcat(list[count], "B");

        count++;
    }

    list[count][0] = '\0';
    if (f_closedir(&dir) != FR_OK) return 1;

    return 0;
}



int chdir(char *dir) {
    return (int)f_chdir(dir);
}

int mkdir(char *dir) {
    return (int)f_mkdir(dir);
}



bool file_exists(const char *path) {
    FILINFO fno;
    FRESULT res = f_stat(path, &fno);

    if (res == FR_OK) {
        return (fno.fattrib & AM_DIR) == 0;
    }
    return false;
}


int create_file(char *path) {
    FIL fil;
    FRESULT fr = f_open(&fil, path, FA_WRITE | FA_CREATE_NEW);
    if (fr == FR_OK) {
        f_close(&fil);
        return 0;
    }
    if (fr == FR_EXIST) {
        return 0;
    }
    return (int)fr;
}

int read_file(const char *path, char *buf, unsigned int bufsize, unsigned int *out_len) {
    FIL fil;
    UINT br = 0;
    if (buf == NULL || bufsize == 0) return 1;
    FRESULT fr = f_open(&fil, path, FA_READ);
    if (fr != FR_OK) return (int)fr;
    fr = f_read(&fil, buf, bufsize - 1, &br);
    f_close(&fil);
    if (fr != FR_OK) return (int)fr;
    buf[br] = '\0';
    if (out_len) *out_len = (unsigned int)br;
    return 0;
}

int write_file(const char *path, const char *buf, unsigned int len) {
    FIL fil;
    UINT bw = 0;
    FRESULT fr = f_open(&fil, path, FA_WRITE | FA_CREATE_ALWAYS);
    if (fr != FR_OK) return (int)fr;
    fr = f_write(&fil, buf, len, &bw);
    f_close(&fil);
    if (fr != FR_OK) return (int)fr;
    if (bw != len) return 1;
    return 0;
}