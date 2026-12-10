/* GoldHEN 2.4b18.14 kpayload @ 0x113dbd, 13 bytes, tail_field.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g(void *);
long f(char *p) { return g(*(void **)(p + 8)); }
