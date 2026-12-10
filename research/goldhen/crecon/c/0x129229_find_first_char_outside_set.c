/* GoldHEN 2.4b18.14 kpayload @ 0x129229, 43 bytes, find_first_char_outside_set.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
__attribute__((section(".text.aux"))) char aux(char c, const char *s) { while (*s) if (*s++ == c) return 1; return 0; }
extern char str[];
char *f(char *s) { while (*s) { if (!aux(*s, str)) return s; s++; } return 0; }
