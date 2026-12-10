/* GoldHEN 2.4b18.14 kpayload @ 0x1386e0, 43 bytes, guard_deref4b.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void h(long,long *,long,unsigned char);
void f(long *p,long a,unsigned char b) { if (p && *p) { long x = *(long *)*p; if (x) h(x,p,a,b); } }
