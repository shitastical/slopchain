/* GoldHEN 2.4b18.14 kpayload @ 0x1022b5, 35 bytes, guard_forward6.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long h(long,long,long,long,long,int);
long f(long a,long *p) { if (!a) return 0; return h(a,p[0],p[2],p[1],0,*(int *)(p + 3)); }
