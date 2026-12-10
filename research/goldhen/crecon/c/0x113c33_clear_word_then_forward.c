/* GoldHEN 2.4b18.14 kpayload @ 0x113c33, 30 bytes, clear_word_then_forward.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned short g;
extern unsigned short h();
extern void j(unsigned);
void f(void) { g=0; j(h()); }
