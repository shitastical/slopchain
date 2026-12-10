/* GoldHEN 2.4b18.14 kpayload @ 0x1315c9, 38 bytes, status_out5.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int h(long,long,long,long,int *);
int f(long a,long b,long c,long d) { int x; if (h(a,b,c,d,&x)) return x; return -1; }
