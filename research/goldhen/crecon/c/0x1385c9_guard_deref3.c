/* GoldHEN 2.4b18.14 kpayload @ 0x1385c9, 40 bytes, guard_deref3.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void h(long,long *,long);
void f(long *p,long a) { if (p && *p) { long x = *(long *)*p; if (x) h(x,p,a); } }
