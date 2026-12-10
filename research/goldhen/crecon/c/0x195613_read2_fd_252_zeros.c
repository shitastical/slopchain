/* GoldHEN 2.4b18.14 kpayload @ 0x195613, 30 bytes, read2_fd_252_zeros.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,unsigned long b) { return rd(0x252,a,0,b,0); }
