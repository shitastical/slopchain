/* GoldHEN 2.4b18.14 kpayload @ 0x198724, 27 bytes, rd_6_int_o2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(int a) { rd(6,a); }
