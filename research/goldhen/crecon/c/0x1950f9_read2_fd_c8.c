/* GoldHEN 2.4b18.14 kpayload @ 0x1950f9, 25 bytes, read2_fd_c8.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *b,unsigned long n) { return rd(0xc8,b,n); }
