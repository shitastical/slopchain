/* GoldHEN 2.4b18.14 kpayload @ 0x11eba0, 18 bytes, null_guard_tail_ptr.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*h)(void*);
void *f(void *p) { if(!p) return 0; return h(p); }
