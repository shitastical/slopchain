/* GoldHEN 2.4b18.14 kpayload @ 0x11a796, 32 bytes, flag_select_then_finish.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char flag;
extern void a(void);
extern void b(void);
extern void finish(void);
void f(void) { if (flag) a(); else b(); finish(); }
