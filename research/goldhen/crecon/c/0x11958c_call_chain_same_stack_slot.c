/* GoldHEN 2.4b18.14 kpayload @ 0x11958c, 97 bytes, call_chain_same_stack_slot.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void a(int *), b(int *), c(int *), d(int *), e(int *), f_(int *), g(int *), h(int *), i(void);
void f(void) {
 int x = 0;
 a(&x); b(&x); c(&x); d(&x); e(&x); f_(&x); g(&x); h(&x); i();
}
