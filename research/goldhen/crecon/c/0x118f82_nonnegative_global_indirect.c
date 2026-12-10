/* GoldHEN 2.4b18.14 kpayload @ 0x118f82, 21 bytes, nonnegative_global_indirect.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int g;
extern void (*h)(int);
void f(void) { int x=g; if(x>=0) h(x); }
