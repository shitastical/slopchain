/* GoldHEN 2.4b18.14 kpayload @ 0x11d276, 38 bytes, indirect_then_field_tail.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long h(int,int,int);
extern void g(void*,char*,long);
extern char s[];
void f(void **a,int b,int c,int d) { long x=h(b,c,d); g(*a,s,x); }
