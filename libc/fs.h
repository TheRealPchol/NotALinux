#include "api.h"

#ifndef FS_H
#define FS_H

int list_directory(const char* path, char (*list)[MAX_LINE_LEN]);
int mkdir(char *dir);
int chdir(char *dir);

#endif
