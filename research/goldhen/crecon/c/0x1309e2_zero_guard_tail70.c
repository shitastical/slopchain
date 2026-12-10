/* GoldHEN 2.4b18.14 kpayload @ 0x1309e2, 23 bytes, zero_guard_tail70.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(void*,long,long);
void f(void *p) { if(p) h(p,0,0x70); }
