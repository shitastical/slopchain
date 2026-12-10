/* GoldHEN 2.4b18.14 kpayload @ 0x11b22d, 42 bytes, read_fd_c8_pair.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(long a,long b) { long s[2] = {a,b}; return rd(0xc8,7,s); }
