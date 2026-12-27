#ifndef ISO9899_STDLIB_H
#define ISO9899_STDLIB_H

#include <errno.h>
#include <stdlib.h>
#include <stdint.h>

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"

static inline double iso9899_atof(const char *nptr) { return atof(nptr); }
static inline int iso9899_atoi(const char *nptr) { return atoi(nptr); }
static inline intptr_t iso9899_atol(const char *nptr) { return atol(nptr); }
static inline long long iso9899_atoll(const char *nptr) { return atoll(nptr); }

static inline double iso9899_strtod(const char *nptr, char **endptr) {
    return strtod(nptr, endptr);
}
static inline float iso9899_strtof(const char *nptr, char **endptr) {
    return strtof(nptr, endptr);
}
static inline long double iso9899_strtold(const char *nptr, char **endptr) {
    return strtold(nptr, endptr);
}
static inline int iso9899_takes_base(int base) {
#if defined(_WIN32)
    if (base != 0 && (base < 2 || base > 36)) {
        errno = EINVAL;
        return 0;
    }
#endif
    return 1;
}
static inline intptr_t iso9899_strtol(const char *nptr, char **endptr, int base) {
    if (!iso9899_takes_base(base)) { return 0; }
    return strtol(nptr, endptr, base);
}
static inline long long iso9899_strtoll(const char *nptr, char **endptr, int base) {
    if (!iso9899_takes_base(base)) { return 0; }
    return strtoll(nptr, endptr, base);
}
static inline uintptr_t iso9899_strtoul(const char *nptr, char **endptr, int base) {
    if (!iso9899_takes_base(base)) { return 0; }
    return strtoul(nptr, endptr, base);
}
static inline unsigned long long iso9899_strtoull(const char *nptr, char **endptr, int base) {
    if (!iso9899_takes_base(base)) { return 0; }
    return strtoull(nptr, endptr, base);
}

static inline int iso9899_rand(void) { return rand(); }
static inline void iso9899_srand(unsigned int seed) { srand(seed); }

static inline void *iso9899_aligned_alloc(size_t alignment, size_t size) {
#if defined(_WIN32)
    if (alignment == 0 || (alignment & (alignment - 1)) != 0) {
        errno = EINVAL;
        return NULL;
    }
    return _aligned_malloc(size == 0 ? 1 : size, alignment);
#else
    return aligned_alloc(alignment, size);
#endif
}
static inline void iso9899_aligned_free(void *ptr) {
#if defined(_WIN32)
    _aligned_free(ptr);
#else
    free(ptr);
#endif
}
static inline void *iso9899_calloc(size_t nmemb, size_t size) {
    return calloc(nmemb, size);
}
static inline void iso9899_free(void *ptr) { free(ptr); }
static inline void *iso9899_malloc(size_t size) { return malloc(size); }
static inline void *iso9899_realloc(void *ptr, size_t size) {
    return realloc(ptr, size == 0 ? 1 : size);
}

static inline int iso9899_atexit(void (*func)(void)) { return atexit(func); }

static inline char *iso9899_getenv(const char *name) { return getenv(name); }

static inline int iso9899_abs(int j) { return abs(j); }
static inline long iso9899_labs(long j) { return labs(j); }
static inline long long iso9899_llabs(long long j) { return llabs(j); }

#pragma clang diagnostic pop

#endif
