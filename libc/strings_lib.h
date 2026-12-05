#ifndef API_STRINGS_H
#define API_STRINGS_H


#include <stddef.h>
#include <string.h>

// Максимум слов в строке длиной 64 байта (32 слова + 1 завершающий NULL)
#define STRINGS_MAX_TOKENS 33

char *strings_trim_space(char *str);

// Разбивает строку по символу sep и возвращает массив строк (заканчивается NULL).
// Если out_count != NULL, записывает туда количество найденных элементов.
char **strings_split(char *str, char sep, int *out_count);

int strings_has_prefix(const char *str, const char *prefix);
int strings_has_suffix(const char *str, const char *suffix);

#endif // API_STRINGS_H
