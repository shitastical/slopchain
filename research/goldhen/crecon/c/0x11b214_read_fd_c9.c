/* GoldHEN 2.4b18.14 kpayload @ 0x11b214, 25 bytes, read_fd_c9.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *b,unsigned long n) { return rd(0xc9,b,n); }
