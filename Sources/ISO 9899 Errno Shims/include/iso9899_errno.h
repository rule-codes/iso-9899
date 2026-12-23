#ifndef ISO9899_ERRNO_H
#define ISO9899_ERRNO_H

#include <errno.h>

static inline int iso9899_get_errno(void) { return errno; }
static inline void iso9899_set_errno(int value) { errno = value; }

static inline int iso9899_EDOM(void) { return EDOM; }
static inline int iso9899_EILSEQ(void) { return EILSEQ; }
static inline int iso9899_ERANGE(void) { return ERANGE; }

#endif
