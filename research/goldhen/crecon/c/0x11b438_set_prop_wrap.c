/* GoldHEN 2.4b18.14 kpayload @ 0x11b438, 59 bytes, set_prop_wrap.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*memsetp)(void*,int,unsigned long);
extern void h(int,void*);
void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(10,&buf); }
