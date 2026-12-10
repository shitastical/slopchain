/* GoldHEN 2.4b18.14 kpayload @ 0x198704, 32 bytes, rd_5_int2_o2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *a,int b,int c) { rd(5,a,b,c); }
