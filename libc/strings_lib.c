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

void int_to_str(int num, char* buf) {
    int i = 0;
    int is_negative = 0;

    if (num == 0) {
        buf[0] = '0';
        buf[1] = '\0';
        return;
    }

    if (num < 0) {
        is_negative = 1;
        num = -num;
    }

    while (num > 0) {
        buf[i++] = (num % 10) + '0';
        num /= 10;
    }

    if (is_negative) {
        buf[i++] = '-';
    }

    buf[i] = '\0';

    int start = 0;
    int end = i - 1;
    while (start < end) {
        char temp = buf[start];
        buf[start] = buf[end];
        buf[end] = temp;
        start++;
        end--;
    }
}

int str_to_int(const char* str) {
    int res = 0;
    int sign = 1;
    int i = 0;

    while (str[i] == ' ') {
        i++;
    }

    if (str[i] == '-') {
        sign = -1;
        i++;
    } else if (str[i] == '+') {
        i++;
    }

    while (str[i] >= '0' && str[i] <= '9') {
        res = res * 10 + (str[i] - '0');
        i++;
    }

    return res * sign;
}

char* strings_join(char* dest, const char* sep, const char* const* strings, unsigned long count) {
    if (!dest) {
        return 0;
    }

    dest[0] = '\0';

    if (!strings || count == 0) {
        return dest;
    }

    if (!sep) {
        sep = "";
    }

    for (unsigned long i = 0; i < count; i++) {
        if (strings[i]) {
            strcat(dest, strings[i]);
        }
        if (i + 1 < count) {
            strcat(dest, sep);
        }
    }

    return dest;
}