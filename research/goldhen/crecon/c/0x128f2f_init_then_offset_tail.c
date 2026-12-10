/* GoldHEN 2.4b18.14 kpayload @ 0x128f2f, 42 bytes, init_then_offset_tail.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void h(void*);
extern void (*g)(void*,void*,long);
void f(void *a,void *b,void *c) { h(a); g((char*)a+0xf0,c,16); }
