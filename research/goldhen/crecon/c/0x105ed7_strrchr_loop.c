/* GoldHEN 2.4b18.14 kpayload @ 0x105ed7, 29 bytes, strrchr_loop.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
char *f(const char *s, int c) { char *r = 0; for (; *s; s++) if (*s == c) r = (char *)s; return r; }
