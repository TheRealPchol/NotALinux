#ifndef API_STRINGS_H
#define API_STRINGS_H


#include <stddef.h>
#include <string.h>

#define STRINGS_MAX_TOKENS 33

char *strings_trim_space(char *str);

char **strings_split(char *str, char sep, int *out_count);

int strings_has_prefix(const char *str, const char *prefix);
int strings_has_suffix(const char *str, const char *suffix);
int str_to_int(const char* str);
void int_to_str(int num, char* buf);

#endif // API_STRINGS_H