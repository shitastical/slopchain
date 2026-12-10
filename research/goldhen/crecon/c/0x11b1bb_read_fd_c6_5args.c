/* GoldHEN 2.4b18.14 kpayload @ 0x11b1bb, 36 bytes, read_fd_c6_5args.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,void *b,void *c,void *d,void *e) { return rd(0xc6,a,b,c,d,e); }
