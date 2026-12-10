/* GoldHEN 2.4b18.14 kpayload @ 0x119a2a, 33 bytes, nested_two_string_call.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *h(char*,char*);
extern void g(void*);
extern char s1[],s2[];
void f(void) { g(h(s1,s2)); }
