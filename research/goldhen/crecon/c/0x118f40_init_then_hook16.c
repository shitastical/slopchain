/* GoldHEN 2.4b18.14 kpayload @ 0x118f40, 28 bytes, init_then_hook16.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void init(void*);
extern void (*hook)(void*,void*);
void f(void *o) { init(o); hook(*(void**)((char*)o+8),*(void**)((char*)o+0x10)); }
