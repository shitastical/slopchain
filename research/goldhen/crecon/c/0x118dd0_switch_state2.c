/* GoldHEN 2.4b18.14 kpayload @ 0x118dd0, 27 bytes, switch_state2.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int h0(void), h1(void);
int f(int *p) { switch (*p) { case 0: return h0(); case 1: return h1(); default: return 0; } }
