/* GoldHEN 2.4b18.14 kpayload @ 0x11e7a6, 23 bytes, tail_global_arg_int.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g;
extern void (*h)(long,void*,long);
void f(void *a,int b) { h(g,a,b); }
