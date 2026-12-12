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

__attribute__((section(".text.startup"))) int main(void) {
    char buff[80];

    if (mount_drive("") != 0) {
        print("[shell] mount failed\r\n");
        return 1;
    }

    while (1) {
        print("#>");
        input(buff, sizeof(buff));

        char *cmd = strings_trim_space(buff);
        if (cmd[0] == '\0') {
            continue;
        }

        if (strcmp(cmd, "kernel-shell") == 0 || strcmp(cmd, "root") == 0) {
            return 0;
        }

        int code = try_run_program(cmd);
        if (code == -1) {
            int er = execute_line(cmd);
            if (er == -1) {
                print("Unknown command: ");
                print(cmd);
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
