/* GoldHEN 2.4b18.14 kpayload @ 0x131aff, 11 bytes, tail_zero4.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g(long,long,long,long);
long f(long a,long b,long c) { return g(a,b,c,0); }
