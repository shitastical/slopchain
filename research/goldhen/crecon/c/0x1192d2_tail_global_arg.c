/* GoldHEN 2.4b18.14 kpayload @ 0x1192d2, 19 bytes, tail_global_arg.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *gp;
extern long g(void *,long);
long f(long x) { return g(gp,x); }
