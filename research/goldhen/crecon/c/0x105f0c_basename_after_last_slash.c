/* GoldHEN 2.4b18.14 kpayload @ 0x105f0c, 30 bytes, basename_after_last_slash.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
__attribute__((section(".text.aux"))) char *aux_105ed7(char *s, int c) { char *r = 0; for (; *s; s++) if (*s == c) r = s; return r; }
char *f(char *s) { char *p = aux_105ed7(s, '/'); return p ? p + 1 : s; }
