/* GoldHEN 2.4b18.14 kpayload @ 0x11b1df, 28 bytes, read_fd_c7_3args.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,unsigned long b,unsigned long c) { return rd(0xc7,a,b,c); }
