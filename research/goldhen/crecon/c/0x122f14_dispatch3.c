/* GoldHEN 2.4b18.14 kpayload @ 0x122f14, 14 bytes, dispatch3.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
void f(void (*fn)(void *,void *,void *), void *a, void *b, void *c) { fn(a,b,c); }
