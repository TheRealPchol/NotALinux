#include "api.h"

#define EDIT_MAX_LINES 64
#define EDIT_LINE_MAX 256

static char lines[EDIT_MAX_LINES][EDIT_LINE_MAX];
static int line_count = 0;

static void buf_clear(void) {
    int i;
    for (i = 0; i < EDIT_MAX_LINES; i++) {
        lines[i][0] = '\0';
    }
    line_count = 0;
}

static void buf_set_line(int ln1, const char *text) {
    int i;
    int idx = ln1 - 1;
    if (idx < 0) return;
    if (idx >= EDIT_MAX_LINES) return;
    if (idx >= line_count) {
        for (i = line_count; i < idx; i++) {
            lines[i][0] = '\0';
        }
        line_count = idx + 1;
    }
    strncpy(lines[idx], text, EDIT_LINE_MAX - 1);
    lines[idx][EDIT_LINE_MAX - 1] = '\0';
}

static void buf_read_line(int ln1) {
    int idx = ln1 - 1;
    if (idx < 0 || idx >= line_count) {
        print("No such line\r\n");
        return;
    }
    print(lines[idx]);
    NEXTL;
}

static void buf_read_range(int a, int b) {
    int i;
    if (a < 1) a = 1;
    if (b > line_count) b = line_count;
    if (a > b || line_count == 0) {
        print("Empty range\r\n");
        return;
    }
    for (i = a; i <= b; i++) {
        print(lines[i - 1]);
        NEXTL;
    }
}

static void buf_delete_line(int ln1) {
    int idx;
    if (ln1 < 1 || ln1 > line_count) {
        print("No such line\r\n");
        return;
    }
    idx = ln1 - 1;
    for (; idx < line_count - 1; idx++) {
        strncpy(lines[idx], lines[idx + 1], EDIT_LINE_MAX - 1);
        lines[idx][EDIT_LINE_MAX - 1] = '\0';
    }
    lines[line_count - 1][0] = '\0';
    line_count--;
}

static void buf_delete_range(int a, int b) {
    int i;
    if (a < 1) a = 1;
    if (b > line_count) b = line_count;
    if (a > b || line_count == 0) {
        print("Empty range\r\n");
        return;
    }
    {
        int countdel = b - a + 1;
        int src = b;
        int dst = a - 1;
        while (src < line_count) {
            strncpy(lines[dst], lines[src], EDIT_LINE_MAX - 1);
            lines[dst][EDIT_LINE_MAX - 1] = '\0';
            dst++;
            src++;
        }
        for (i = 0; i < countdel; i++) {
            if (dst < EDIT_MAX_LINES) lines[dst][0] = '\0';
            dst++;
        }
        line_count -= countdel;
        if (line_count < 0) line_count = 0;
    }
}

static void load_file_to_buf(const char *name) {
    char tmp[8192];
    unsigned int n = 0;
    buf_clear();
    if (!file_exists(name)) {
        return;
    }
    if (read_file(name, tmp, sizeof(tmp), &n) != 0) {
        print("Read error\r\n");
        return;
    }
    tmp[sizeof(tmp) - 1] = '\0';
    if (n == 0) {
        return;
    }
    {
        char *p = tmp;
        char *start = tmp;
        while (*p != '\0') {
            if (*p == '\n') {
                *p = '\0';
                if (line_count < EDIT_MAX_LINES) {
                    strncpy(lines[line_count], start, EDIT_LINE_MAX - 1);
                    lines[line_count][EDIT_LINE_MAX - 1] = '\0';
                    {
                        int L = strlen(lines[line_count]);
                        if (L > 0 && lines[line_count][L - 1] == '\r') {
                            lines[line_count][L - 1] = '\0';
                        }
                    }
                    line_count++;
                }
                start = p + 1;
            }
            p++;
        }
        if (start <= p && line_count < EDIT_MAX_LINES) {
            strncpy(lines[line_count], start, EDIT_LINE_MAX - 1);
            lines[line_count][EDIT_LINE_MAX - 1] = '\0';
            {
                int L = strlen(lines[line_count]);
                if (L > 0 && lines[line_count][L - 1] == '\r') {
                    lines[line_count][L - 1] = '\0';
                }
            }
            line_count++;
        }
    }
}

static int save_buf_to_file(const char *name) {
    static char out[8192];
    int i;
    unsigned int pos = 0;
    out[0] = '\0';
    for (i = 0; i < line_count; i++) {
        unsigned int L = strlen(lines[i]);
        if (pos + L + 3 >= sizeof(out)) {
            print("File too large\r\n");
            return 1;
        }
        strcpy(out + pos, lines[i]);
        pos += L;
        if (i + 1 < line_count) {
            out[pos++] = '\n';
            out[pos] = '\0';
        }
    }
    if (write_file(name, out, strlen(out)) != 0) {
        print("Write error\r\n");
        return 1;
    }
    return 0;
}

static int execute_command(char *line, char *filename) {
    int argc = 0;
    char **args;
    char *c = strings_trim_space(line);
    if (strlen(c) == 0) return 0;
    args = strings_split(c, ' ', &argc);
    if (argc <= 0 || args[0] == NULL) return 0;
    if (!strcmp(args[0], "o")) {
        if (argc < 2) {
            print("Usage: o <file>\r\n");
            return 0;
        }
        if (!file_exists(args[1])) {
            create_file(args[1]);
        }
        strcpy(filename, args[1]);
        load_file_to_buf(filename);
        print("Opened: ");
        print(filename);
        NEXTL;
    } else if (!strcmp(args[0], "i")) {
        print("Active file: ");
        print(filename);
        NEXTL;
    } else if (!strcmp(args[0], "l")) {
        int i;
        for (i = 0; i < line_count; i++) {
            print_uint((unsigned int)(i + 1));
            print(": ");
            print(lines[i]);
            NEXTL;
        }
    } else if (!strcmp(args[0], "r")) {
        if (argc < 2) {
            print("Usage: r <line>\r\n");
            return 0;
        }
        buf_read_line(str_to_int(args[1]));
    } else if (!strcmp(args[0], "d")) {
        if (argc < 2) {
            print("Usage: d <start>-<end>\r\n");
            return 0;
        }
        {
            char *dash = strchr(args[1], '-');
            if (dash == NULL) {
                print("Usage: d <start>-<end>\r\n");
                return 0;
            }
            *dash = '\0';
            buf_read_range(str_to_int(args[1]), str_to_int(dash + 1));
        }
    } else if (!strcmp(args[0], "u")) {
        if (argc < 2) {
            print("Usage: u <line>\r\n");
            return 0;
        }
        buf_delete_line(str_to_int(args[1]));
    } else if (!strcmp(args[0], "ud")) {
        if (argc < 2) {
            print("Usage: ud <start>-<end>\r\n");
            return 0;
        }
        {
            char *dash = strchr(args[1], '-');
            if (dash == NULL) {
                print("Usage: ud <start>-<end>\r\n");
                return 0;
            }
            *dash = '\0';
            buf_delete_range(str_to_int(args[1]), str_to_int(dash + 1));
        }
    } else if (!strcmp(args[0], "s")) {
        if (argc < 3) {
            print("Usage: s <line> <text>\r\n");
            return 0;
        }
        {
            int ln = str_to_int(args[1]);
            if (ln < 1) {
                print("Bad line number\r\n");
                return 0;
            }
            {
                static char textbuf[EDIT_LINE_MAX];
                int i;
                textbuf[0] = '\0';
                for (i = 2; i < argc; i++) {
                    if (i > 2) strcat(textbuf, " ");
                    strcat(textbuf, args[i]);
                }
                buf_set_line(ln, textbuf);
            }
        }
    } else if (!strcmp(args[0], "w")) {
        if (!strcmp(filename, "No file")) {
            print("No file opened\r\n");
            return 0;
        }
        if (save_buf_to_file(filename) == 0) {
            print("Saved\r\n");
        }
    } else if (!strcmp(args[0], "m")) {
        if (argc < 2) {
            print("Usage: m <macro.edr>\r\n");
            return 0;
        }
        {
            char mtmp[4096];
            unsigned int mn = 0;
            if (!file_exists(args[1])) {
                print("Macro not found\r\n");
                return 0;
            }
            if (read_file(args[1], mtmp, sizeof(mtmp), &mn) != 0) {
                print("Macro read error\r\n");
                return 0;
            }
            mtmp[sizeof(mtmp) - 1] = '\0';
            {
                char *mp = mtmp;
                char *mstart = mtmp;
                while (1) {
                    if (*mp == '\n' || *mp == '\0') {
                        char saved = *mp;
                        *mp = '\0';
                        {
                            char *mc = strings_trim_space(mstart);
                            if (strlen(mc) > 0) {
                                print("> ");
                                print(mc);
                                NEXTL;
                                execute_command(mc, filename);
                            }
                        }
                        if (saved == '\0') break;
                        mstart = mp + 1;
                    }
                    mp++;
                }
            }
        }
    } else if (!strcmp(args[0], "q")) {
        return 1;
    } else {
        print("Unknown command: ");
        print(args[0]);
        NEXTL;
    }
    return 0;
}

ENTRY(void) {
    if (mount_drive("") != 0) {
        print("Mount failed\r\n");
        return;
    }
    print("NotALinux text editor\r\n");
    {
        char filename[80];
        strcpy(filename, "No file");
        buf_clear();
        while (true) {
            char inp[79];
            print(">");
            input(inp, sizeof(inp));
            if (execute_command(inp, filename) != 0) break;
        }
    }
}