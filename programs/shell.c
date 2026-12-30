#include "api.h"

static int try_run_program(const char *cmd) {
    static const char *dirs[] = { "0:/bin/", "0:/" };
    char path[96];

    for (unsigned int i = 0; i < sizeof(dirs) / sizeof(dirs[0]); i++) {
        strcpy(path, dirs[i]);
        strcat(path, cmd);
        strcat(path, ".BIN");
        if (file_exists(path)) {
            return run(path);
        }
    }

    return -1;
}

ENTRY(void) {
    char buff[78];

    if (mount_drive("") != 0) {
        print("[shell] mount failed\r\n");
        return ;
    }

    while (1) {
        print("#>");
        input(buff, sizeof(buff));

        char *cmd = strings_trim_space(buff);
        
        if (cmd[0] == '\0') {
            continue;
        }

        char line_copy[78];
        strcpy(line_copy, cmd);

        int argc = 0;
        char **args = strings_split(cmd, ' ', &argc);

        {
            unsigned char __far *mb = (unsigned char __far *)(((unsigned long)0x0000 << 16) | 0x0510);
            int i;
            unsigned int off = 4;
            mb[0] = (unsigned char)(argc & 0xFF);
            mb[1] = (unsigned char)((argc >> 8) & 0xFF);
            mb[2] = 0;
            mb[3] = 0;
            for (i = 0; i < argc && off < 250; i++) {
                const char *s = args[i] ? args[i] : "";
                while (*s && off < 255) {
                    mb[off++] = (unsigned char)*s++;
                }
                if (off < 255) {
                    mb[off++] = '\0';
                }
            }
            mb[2] = (unsigned char)((off - 4) & 0xFF);
            mb[3] = (unsigned char)(((off - 4) >> 8) & 0xFF);
        } 

        if (argc == 0 || args[0] == NULL) {
            continue;
        }

        if (strcmp(args[0], "kernel-shell") == 0 || strcmp(args[0], "root") == 0) {
            return;
        }

        int code = try_run_program(args[0]);
        if (code == -1) {
            int er = execute_line(line_copy);
            if (er == -1) {
                print("Unknown command: ");
                print(args[0]);
                print("\r\n");
            } else if (er > 0) {
                print("Error. Code: ");
                print_uint((unsigned int)er);
                print("\r\n");
            }
        } else if (code != 0) {
            print("Error. Code: ");
            print_uint((unsigned int)code);
            print("\r\n");
        }
    }
}
