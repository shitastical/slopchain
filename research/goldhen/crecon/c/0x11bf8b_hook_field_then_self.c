/* GoldHEN 2.4b18.14 kpayload @ 0x11bf8b, 28 bytes, hook_field_then_self.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(void*);
void f(void *o) { h(*(void**)((char*)o+8)); h(o); }
