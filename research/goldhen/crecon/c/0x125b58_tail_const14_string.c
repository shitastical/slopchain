/* GoldHEN 2.4b18.14 kpayload @ 0x125b58, 22 bytes, tail_const14_string.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(long,char*);
extern char s[];
void f(void) { h(14,s); }
