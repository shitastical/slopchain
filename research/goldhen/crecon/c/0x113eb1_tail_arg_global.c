/* GoldHEN 2.4b18.14 kpayload @ 0x113eb1, 17 bytes, tail_arg_global.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long g;
extern void (*h)(long,long);
void f(long a) { h(a,g); }
