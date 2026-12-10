/* GoldHEN 2.4b18.14 kpayload @ 0x113e99, 24 bytes, tail_arg_zext_global.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g;
extern void (*h)(unsigned long,long,long);
void f(unsigned a) { h(a,g,2); }
