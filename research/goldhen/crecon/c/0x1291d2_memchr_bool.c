/* GoldHEN 2.4b18.14 kpayload @ 0x1291d2, 18 bytes, memchr_bool.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
char f(char c, const char *s) { while (*s) if (*s++ == c) return 1; return 0; }
