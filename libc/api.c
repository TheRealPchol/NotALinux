#include "api.h"


const char build_date[] = __DATE__;
const char build_time[] = __TIME__;
const char os_version[] = NAL_VERSION;

/* Объявляем внешние ассемблерные метки из print.o */
extern void print_print(void);
extern void print_clear(void);
extern unsigned int keyboard_getch(void);
extern unsigned int keyboard_key_ready(void);

FATFS root_fat;

void print(const char* str) {
    /* Кладем указатель str в регистр SI и вызываем print_print.
       Сам print_print сохраняет и восстанавливает SI, AX, BX внутри себя. */
    asm volatile (
        "call print_print"
        :
        : "S"(str)
        : "memory"
    );
}

void clear_screen(void) {
    asm volatile ("call print_clear");
}


void input(char* buffer, unsigned int max_len) {
    /* "D" загружает buffer в регистр DI
       "c" загружает max_len в регистр CX
       Сам readline_readline сохраняет и восстанавливает DI, CX, AX, BX */
    asm volatile (
        "call readline_readline"
        :
        : "D"(buffer), "c"(max_len)
        : "memory"
    );
}

void shutdown(void) {
    asm volatile (
        "call apm_shutdown"
    );
}

void reboot(void) {
    asm volatile (
        "call apm_reboot"
    );
}

/* Вспомогательная функция вывода целого числа на экран (аналог itoa + print) */
void print_uint(unsigned int num) {
    char buf[6];        /* Максимум 5 цифр для uint16 (до 65535) + '\0' */
    int i = 4;
    buf[5] = '\0';
    
    if (num == 0) {
        print("0");
        return;
    }
    
    while (num > 0 && i >= 0) {
        buf[i] = (num % 10) + '0';
        num /= 10;
        i--;
    }
    
    print(&buf[i + 1]);
}

/* Возвращает объем базовой памяти (до 1 МБ) в килобайтах через BIOS int 0x12 */
unsigned int get_free_memory_kb(void) {
    unsigned int kb;
    asm volatile (
        "int $0x12"
        : "=a"(kb)      /* Результат из регистра AX сохраняется в переменную kb */
        :
        : "memory"
    );
    return kb;
}

unsigned int getch(void) {
    unsigned int ch;
    asm volatile (
        "call keyboard_getch"
        : "=a" (ch)
        :
        : "memory"
    );
    return ch;
}


unsigned int getTick() {
    unsigned int tick;
    asm volatile (
        "call time_get_tick"
        : "=a" (tick)
        :
        : "memory"
    );
    return tick;
}

void sleep(float seconds) {
    /* В 16-битном режиме int переполняется уже на 0.033 с, поэтому
       считаем в unsigned long (32 бита). BIOS ждет время в CX:DX. */
    unsigned long microseconds = (unsigned long)(seconds * 1000000.0f);
    asm volatile (
        "call time_sleep"
        :
        : "c" ((unsigned int)(microseconds >> 16)),       // старшее слово -> CX
          "d" ((unsigned int)(microseconds & 0xFFFF))     // младшее слово -> DX
        : "ax", "memory"
    );
}




int mount_drive(const char* drive) {
    return (int)f_mount(&root_fat, drive, 1);
}

void pass() { return; }

char **getArgs(int *argc) {
    static char buf[256];
    static char *argv[33];
    unsigned int i;
    unsigned int count;
    unsigned int len;
    unsigned char __far *mb = (unsigned char __far *)(((unsigned long)0x0000 << 16) | 0x0510);

    count = (unsigned int)mb[0] | ((unsigned int)mb[1] << 8);
    len = (unsigned int)mb[2] | ((unsigned int)mb[3] << 8);
    if (count > 32 || len > 252) {
        if (argc) *argc = 0;
        argv[0] = NULL;
        return argv;
    }

    for (i = 0; i < len && i < sizeof(buf) - 1; i++) {
        buf[i] = (char)mb[4 + i];
    }
    buf[i] = '\0';

    {
        unsigned int p = 0;
        unsigned int n = 0;
        while (n < count && p < len) {
            argv[n++] = &buf[p];
            while (p < len && buf[p] != '\0') {
                p++;
            }
            if (p < len) {
                p++;
            }
        }
        argv[n] = NULL;
        if (argc) *argc = (int)n;
    }

    return argv;
}

void kernel_panic(const char* code, const char* cause) {
    print_clear();
    print("An error was ocured\r\n");
    print("stop code: ");
    print(code);
    NEXTL;
    if (cause != NULL) {
        print("cause: ");
        print(cause);
        NEXTL;
    }

    print("Press any key for reboot\r\n");
    /* Сбрасываем клавиши, оставшиеся в BIOS-буфере от введённой команды,
       иначе паника мгновенно перезагрузится до того, как её увидят. */
    while (keyboard_key_ready()) {
        getch();
    }
    getch();
    reboot();    
}

void read_strings_from_ds_si(void) {
    uint16_t seg, off;

    __asm__ __volatile__ (
        "mov %%ds, %0\n\t"
        "mov %%si, %1"
        : "=r"(seg), "=r"(off)
    );

    uint16_t __far *offsets = (uint16_t __far *)(((uint32_t)seg << 16) | off);

    for (int i = 0; offsets[i] != 0; i++) {
        char __far *str = (char __far *)(((uint32_t)seg << 16) | offsets[i]);
        char first_char = str[0];
        (void)first_char;
    }
}
