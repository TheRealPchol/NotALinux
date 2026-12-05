#include "strings_lib.h"
#include <string.h>

static int is_space(char c) {
    return c == ' ' || c == '\t' || c == '\n' || c == '\r';
}

char *strings_trim_space(char *str) {
    if (!str) return NULL;

    while (is_space(*str)) {
        str++;
    }

    if (*str == '\0') {
        return str;
    }

    char *end = str + strlen(str) - 1;
    while (end > str && is_space(*end)) {
        *end = '\0';
        end--;
    }

    return str;
}

char **strings_split(char *str, char sep, int *out_count) {
    // Статический массив указателей — безопасен для Real Mode
    static char *tokens[STRINGS_MAX_TOKENS];
    int count = 0;

    if (!str || *str == '\0') {
        tokens[0] = NULL;
        if (out_count) *out_count = 0;
        return tokens;
    }

    char *p = str;
    while (*p != '\0' && count < STRINGS_MAX_TOKENS - 1) {
        // Пропускаем подряд идущие разделители (чтобы "echo   hi" дало ["echo", "hi"])
        while (*p == sep) {
            *p = '\0';
            p++;
        }

        if (*p == '\0') break;

        // Запоминаем начало слова
        tokens[count++] = p;

        // Ищем следующий разделитель
        while (*p != '\0' && *p != sep) {
            p++;
        }
    }

    tokens[count] = NULL; // Маркер конца массива (как argv в Си)
    if (out_count) *out_count = count;

    return tokens;
}

int strings_has_prefix(const char *str, const char *prefix) {
    if (!str || !prefix) return 0;
    return strncmp(str, prefix, strlen(prefix)) == 0;
}

int strings_has_suffix(const char *str, const char *suffix) {
    if (!str || !suffix) return 0;
    size_t str_len = strlen(str);
    size_t suf_len = strlen(suffix);
    if (suf_len > str_len) return 0;
    return strcmp(str + (str_len - suf_len), suffix) == 0;
}
