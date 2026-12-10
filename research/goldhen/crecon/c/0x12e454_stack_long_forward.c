/* GoldHEN 2.4b18.14 kpayload @ 0x12e454, 36 bytes, stack_long_forward.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void h(void*,void*,void*,unsigned long,unsigned long,int);
void f(void *a,void *b,long c,int d) { long x=c; h(a,b,&x,0,0,d); }
