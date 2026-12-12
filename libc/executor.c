#include "api.h"
#include "runner.h"
#include <string.h>

int execute_line(char* line) {
    int argc = 0;
    char **args = strings_split(line, ' ', &argc);
    if (argc == 0 || args[0] == NULL) {
        return 0;
    }

    if (strcmp(args[0], "cls") == 0 || strcmp(args[0], "clear") == 0) {
        clear_screen();
        return 0;
    } else if (strcmp(args[0], "shutdown") == 0 || strcmp(args[0], "poweroff") == 0 || strcmp(args[0], "shut") == 0) {
        shutdown();
        return 0;
    } else if (strcmp(args[0], "reboot") == 0) {
        reboot();
        return 0;
    } else if (strcmp(args[0], "nal") == 0) {
        if (argc > 1 && strcmp(args[1], "ver") == 0) {
            print(os_version);
            print("\r\n");
        } else if (argc > 1 && strcmp(args[1], "sys") == 0) {
            print("NAL SYSTEM INFORMER\r\n");
            print("built: ");
            print(build_date);
            print(", ");
            print(build_time);
            print("\r\n");
            print("Version:");
            print(os_version);
            print("\r\n");
            unsigned int free_kb = get_free_memory_kb();
            print("Base memory: ");
            print_uint(free_kb);
            print("KB\r\n");
        } else if (argc > 1 && strcmp(args[1], "getch") == 0) {
            unsigned int ch = getch();
            print_uint(ch);
            print("\r\n");
        } else {
            print("usage: nal [command]\r\n");
            print("Available commands:\r\n");
            print("     ver\r\n");
            print("     sys\r\n");
            print("     getch\r\n");
        }
        return 0;
    } else if (strcmp(args[0], "sleep") == 0) {
        sleep(1);
        print_uint(getTick());
        print("\r\n");
        return 0;
    } else if (strcmp(args[0], "rand") == 0) {
        unsigned int value = randint(0, 1000);
        print_uint(value);
        print("\r\n");
        return 0;
    } else if (strcmp(args[0], "pwd") == 0) {
        char cwd[80];
        FRESULT res = f_getcwd(cwd, sizeof(cwd));
        if (res == FR_OK) {
            print(cwd);
        } else {
            print("Error: ");
            print_uint((unsigned int)res);
        }
        print("\r\n");
        return 0;
    } else if (strcmp(args[0], "ls") == 0) {
        static char result[MAX_ITEMS][MAX_LINE_LEN];
        int res = list_directory(argc > 1 ? args[1] : NULL, result);
        if (res != 0) {
            print("Error\r\n");
        } else {
            int i;
            for (i = 0; i < MAX_ITEMS && result[i][0] != '\0'; i++) {
                print(result[i]);
                print("\r\n");
            }
        }
        return 0;
    } else if (strcmp(args[0], "cd") == 0) {
        char *d = args[1];
        if (argc == 1) {
            d = "0:/";
        }
        {
            int c = chdir(d);
            if (c != 0) {
                print("Error. Code: ");
                print_uint(c);
                print("\r\n");
            }
        }
        return 0;
    } else if (strcmp(args[0], "mkdir") == 0) {
        if (argc > 1) {
            mkdir(args[1]);
        }
        return 0;
    } else if (strcmp(args[0], "rm") == 0) {
        if (argc > 1) {
            FRESULT code = f_unlink(args[1]);
            if (code != 0) {
                print("Error. Code: ");
                print_uint(code);
                print("\r\n");
            }
        }
        return 0;
    } else if (!strcmp(args[0], "touch")) {
        if (argc > 1) {
            int code = create_file(args[1]);
            if (code != 0) {
                print("Error. Code: ");
                print_uint((unsigned int)code);
                print("\r\n");
            }
        }
        return 0;
    } else {
        int code = run(args[0]);
        if (code == 5) {
            return -1;
        } else if (code != 0) {
            print("Error. Code: ");
            print_uint((unsigned int)code);
            print("\r\n");
        }
        return code;
    }
}