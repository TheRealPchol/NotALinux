#include "api.h"

ENTRY(void) {
    print("Guess a number\r\n");
    print("Type 'q' for exit\r\n");

    char buf[8];
    int ran = randint(1, 99);
    int attempts = 0;

    while (true) {
        print(">");
        input(buf, sizeof(buf));

        char *a = strings_trim_space(buf);
        if (a[0] == '\0') {
            continue;
        } else if (strcmp(a, "q") == 0) {
            break;
        }

        int int_input = str_to_int(a);
        attempts++;

        if (int_input > ran) {
            print("Less!\r\n");
        } else if (int_input < ran) {
            print("Bigger!\r\n");
        } else {
            print("You guess!\r\n");
            print("Attempts: ");
            print_uint(attempts);
            NEXTL;
            break;
        }
    }
}
