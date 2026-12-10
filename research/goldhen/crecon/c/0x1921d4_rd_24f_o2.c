/* GoldHEN 2.4b18.14 kpayload @ 0x1921d4, 33 bytes, rd_24f_o2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(int a,long b,long c) { rd(0x24f,a,b,c); }
