/* GoldHEN 2.4b18.14 kpayload @ 0x198744, 28 bytes, rd_a_ptr_o2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *a) { rd(0xa,a); }
