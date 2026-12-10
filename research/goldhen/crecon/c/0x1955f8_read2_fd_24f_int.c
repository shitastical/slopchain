/* GoldHEN 2.4b18.14 kpayload @ 0x1955f8, 27 bytes, read2_fd_24f_int.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(int a,long b,long c) { return rd(0x24f,a,b,c); }
