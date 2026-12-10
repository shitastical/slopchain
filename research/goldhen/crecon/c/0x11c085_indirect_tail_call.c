/* GoldHEN 2.4b18.14 kpayload @ 0x11c085, 10 bytes, indirect_tail_call.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*g)(void);
void f(void) { g(); }
