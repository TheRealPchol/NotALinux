#ifndef API_H
#define API_H

#define MAX_ITEMS 64
#define MAX_LINE_LEN 320
#define ENTRY __attribute__((section(".text.startup"))) void main
#define NEXTL print("\r\n")

#include "strings_lib.h"
#include "executor.h"
#include "random.h"
#include "fatfs/ff.h"
#include "fs.h"
#include "stdbool.h"
#include "runner.h"

extern const char build_date[];
extern const char build_time[];
extern const char os_version[];
extern FATFS root_fat;

void print(const char*);
void clear_screen(void);
void kernel_panic(const char* code, const char* cause);
void input(char* buffer, unsigned int max_len);
void shutdown(void);
void reboot(void);

unsigned int get_free_memory_kb(void);
void print_uint(unsigned int num);
unsigned int getch(void);
unsigned int getTick();
void sleep(float seconds);
int mount_drive(const char* drive);
void pass();

char **getArgs(int *argc);

#endif
