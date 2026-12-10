/* GoldHEN 2.4b18.14 kpayload @ 0x1031af, 42 bytes, lookup_string_pair_shift.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(char*);
extern void h(void*,void*,unsigned long);
extern char s1[],s2[];
void f(void) { h(lookup(s1),s2,(unsigned long)0x4d<<29); }
