/* GoldHEN 2.4b18.14 kpayload @ 0x11c054, 25 bytes, read_fd_bc.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *b,unsigned long n) { return rd(0xbc,b,n); }
