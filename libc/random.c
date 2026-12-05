#include "api.h"

static unsigned int global_seed = 0;
static int seeded = 0;

unsigned int seed(const unsigned int *s) {
    if (s == NULL) {
        global_seed = getTick();
        seeded = 1;
        return global_seed;
    }
    global_seed = *s;
    seeded = 1;
    return global_seed;
}

unsigned int randint(unsigned int a, unsigned int b) {
    unsigned int l;

    if (!seeded) {
        seed(NULL);
    }
    if (b <= a) {
        return a;
    }

    global_seed = (unsigned int)(global_seed * 25173u + 13849u);
    l = (unsigned int)(b - a + 1u);
    return (unsigned int)(a + (global_seed % l));
}