/* GoldHEN 2.4b18.14 kpayload @ 0x11a7b6, 37 bytes, five_arg_string_tail.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)();
extern char s1[],s2[];
void f(void *a,void *b) { h(b,0x100,s2,s1,a); }
