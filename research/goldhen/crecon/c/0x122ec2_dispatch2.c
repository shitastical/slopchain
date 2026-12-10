/* GoldHEN 2.4b18.14 kpayload @ 0x122ec2, 11 bytes, dispatch2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
void f(void (*fn)(void *,void *), void *a, void *b) { fn(a,b); }
