/* GoldHEN 2.4b18.14 kpayload @ 0x129788, 12 bytes, null_guard_tail_no_cet.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(void*);
void f(void *p) { if(p) h(p); }
