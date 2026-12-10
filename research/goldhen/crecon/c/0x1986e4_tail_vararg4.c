/* GoldHEN 2.4b18.14 kpayload @ 0x1986e4, 24 bytes, tail_vararg4.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g(long,...);
long f(int a,long b,long c) { return g(4,a,b,c); }
