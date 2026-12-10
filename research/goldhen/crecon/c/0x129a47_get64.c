/* GoldHEN 2.4b18.14 kpayload @ 0x129a47, 9 bytes, get64.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
unsigned long long f(unsigned char *p) { return *(unsigned long long *)(p + 16); }
