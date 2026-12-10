/* GoldHEN 2.4b18.14 kpayload @ 0x11c06d, 24 bytes, read_fd_f_int.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,int b) { return rd(0xf,a,b); }
