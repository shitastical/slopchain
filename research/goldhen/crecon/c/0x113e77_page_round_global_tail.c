/* GoldHEN 2.4b18.14 kpayload @ 0x113e77, 34 bytes, page_round_global_tail.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void **g;
extern void (*h)(void*,unsigned long);
void f(void *p) { h(*g,((unsigned long)p+0x3fff)&~0x3fffUL); }
