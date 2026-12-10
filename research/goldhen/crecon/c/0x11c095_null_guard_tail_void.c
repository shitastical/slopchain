/* GoldHEN 2.4b18.14 kpayload @ 0x11c095, 16 bytes, null_guard_tail_void.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(void*);
void f(void *p) { if(p) h(p); }
