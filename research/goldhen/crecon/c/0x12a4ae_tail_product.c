/* GoldHEN 2.4b18.14 kpayload @ 0x12a4ae, 17 bytes, tail_product.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(long);
void f(long a,long b,long c) { h(b*c); }
