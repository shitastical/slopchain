/* GoldHEN 2.4b18.14 kpayload @ 0x12be06, 23 bytes, align_mask.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
unsigned f(void *p) { unsigned long long b = *(unsigned long long *)((char *)p + 0x20); unsigned a = *(unsigned *)p; if (!b) return 0; unsigned n = (unsigned)(b - 1); return n & (unsigned)(b - (a & n)); }
