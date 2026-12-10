/* GoldHEN 2.4b18.14 kpayload @ 0x10325a, 53 bytes, lookup_global_shift4d.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *lookup(char*);
extern void h(void*,void*,long,long,long);
extern char s1[],s2[];
extern int n;
void f(void) { void *p=lookup(s1); h(p,s2,n,(unsigned long)0x4d<<29,0); }
