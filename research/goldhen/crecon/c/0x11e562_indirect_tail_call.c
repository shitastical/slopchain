/* GoldHEN 2.4b18.14 kpayload @ 0x11e562, 10 bytes, indirect_tail_call.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*g)(void);
void f(void) { g(); }
