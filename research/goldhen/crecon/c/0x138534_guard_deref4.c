/* GoldHEN 2.4b18.14 kpayload @ 0x138534, 43 bytes, guard_deref4.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void h(long,long *,long,long);
void f(long *p,long a,long b) { if (p && *p) { long x = *(long *)*p; if (x) h(x,p,a,b); } }
