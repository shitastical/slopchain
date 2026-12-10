/* GoldHEN 2.4b18.14 kpayload @ 0x105fe7, 23 bytes, memcpy_loop.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
void f(char *d, const char *s, unsigned long n) { for (unsigned long i = 0; i < n; i++) d[i] = s[i]; }
