/* GoldHEN 2.4b18.14 kpayload @ 0x1921fc, 36 bytes, rd_252_o2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *a,unsigned long b) { rd(0x252,a,0,b,0); }
