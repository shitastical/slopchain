/* GoldHEN 2.4b18.14 kpayload @ 0x198004, 34 bytes, rd_c7_o2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *a,unsigned long b,unsigned long c) { rd(0xc7,a,b,c); }
