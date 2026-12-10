/* GoldHEN 2.4b18.14 kpayload @ 0x198034, 31 bytes, rd_c8_o2b.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *b,unsigned long n) { rd(0xc8,b,n); }
