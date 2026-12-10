/* GoldHEN 2.4b18.14 kpayload @ 0x103e75, 107 bytes, locked_map_retry.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*h)(long,long,long,unsigned,int);
void f(long a,long b,long c,unsigned d) { long s = *(long *)(a + 0x168); long e = ((c + 0x3fff) & ~0x3fffUL) + b; if (h(s,b,e,d,1) == 0) h(s,b,e,d,0); }
