#include "api.h"
#include <stdbool.h>

#ifndef FS_H
#define FS_H

int list_directory(const char* path, char (*list)[MAX_LINE_LEN]);
int mkdir(char *dir);
int chdir(char *dir);
bool file_exists(const char *path);
int create_file(char *path);
int read_file(const char *path, char *buf, unsigned int bufsize, unsigned int *out_len);
int write_file(const char *path, const char *buf, unsigned int len);

#endif
