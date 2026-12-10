/* GoldHEN 2.4b18.14 kpayload @ 0x1288ac, 49 bytes, init_two_calls.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long h0(long,long,char *);
extern long h1(void);
extern long g1,g2;
extern char str[];
void f(long *p) { *(long *)((char *)p + 0x10) = h0(g1,g2,str + 6); *(long *)((char *)p + 8) = h1(); }
