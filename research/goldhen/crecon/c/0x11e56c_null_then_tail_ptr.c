/* GoldHEN 2.4b18.14 kpayload @ 0x11e56c, 28 bytes, null_then_tail_ptr.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g;
extern void *(*h)(long,void*);
void *f(void *p) { if(!p) return 0; return h(g,p); }
