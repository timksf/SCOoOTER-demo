/* Minimal C runtime for the freestanding demo and SEGGER RTT. */
#include <string.h>

void *memcpy(void *destination, const void *source, size_t length) {
    char *to = destination;
    const char *from = source;

    while (length-- != 0u) {
        *to++ = *from++;
    }
    return destination;
}

void *memset(void *destination, int value, size_t length) {
    char *to = destination;

    while (length-- != 0u) {
        *to++ = (char)value;
    }
    return destination;
}

size_t strlen(const char *string) {
    size_t length = 0u;

    while (string[length] != '\0') {
        ++length;
    }
    return length;
}

/* The compiler calls this for multiplications, because RV32I has no mul. */
unsigned int __mulsi3(unsigned int a, unsigned int b) {
    unsigned int result = 0u;

    for (; b != 0u; b >>= 1, a <<= 1) {
        if ((b & 1u) != 0u) {
            result += a;
        }
    }
    return result;
}
