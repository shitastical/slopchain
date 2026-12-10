/* GoldHEN 2.4b18.14 kpayload @ 0x1157c4, 41 bytes, stack_buffer_init_and_fini.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void myinit(void *);
extern void (*myfini)(void *);
void f(void) { char b[256]; myinit(b); myfini(b); }
