#include "api.h"
#include "kern_tools.h"

void kernel_main() {
    print("[OK] Kernel start\r\n");
    print("[INFO] Start mounting drive\r\n");

    int mount_code = mount_drive("");
    if (mount_code != 0) {
        if (mount_code == 1) { print("[ERROR] FR_DISK_ERR\r\n"); }
        else if (mount_code == 2) { print("[ERROR] FR_INT_ERR\r\n"); }
        else if (mount_code == 3) { print("[ERROR] FR_NOT_READY\r\n"); }
        else if (mount_code == 4) { print("[ERROR] FR_NO_FILE\r\n"); }
        else if (mount_code == 13) { print("[ERROR] FR_NO_FILESYSTEM\r\n"); }
        else {
            print("[ERROR] mount=");
            print_uint((unsigned int)mount_code);
            print("\r\n");
        }
        print("Kernel init failed.\r\n");
        print("Press ctrl+alt+del for restart\r\n");
        while (1) {
            asm volatile ("hlt");
        }
    }

    print("[OK] Drive was mounted\r\n");
    print("[INFO] Searching for shell file...\r\n");

    if (file_exists("0:/bin/shell.bin")) {
        print("[OK] Shell found.\r\n");
        int code = run("0:/bin/shell.bin");
        if (code != 0) {
            print("[ERROR] Shell failed. Code: ");
            print_uint((unsigned int)code);
            print("\r\n");
        }
    } else {
        print("[WARNING] Shell file not found\r\n");
    }

    print("Welcome to NotALinux\r\n");

    char cmd_buffer[80];
    while (1) {
        print(get_prompt());
        input(cmd_buffer, sizeof(cmd_buffer));

        char *line = strings_trim_space(cmd_buffer);
        if (line[0] == '\0') {
            continue;
        }
        if (strcmp(line, "exit") == 0) {
            return;
        }

        {
            int er = execute_line(line);
            if (er == -1) {
                print("Unknown command: ");
                print(line);
                print("\r\n");
            } else if (er > 0) {
                print("Error. Code: ");
                print_uint((unsigned int)er);
                print("\r\n");
            }
        }
    }
}
