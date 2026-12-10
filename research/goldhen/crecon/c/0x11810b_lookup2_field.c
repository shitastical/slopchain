/* GoldHEN 2.4b18.14 kpayload @ 0x11810b, 44 bytes, lookup2_field.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long *h0(void);
extern long *h1(long *,long);
long f(long a,long b,long c) { long *p = h0(); if (!p) return 0; p = h1(p,c); if (!p) return 0; return *(long *)(p + 1); }
