extern void (*h1)(long);
extern int (*h2)(long,long,long);
extern void (*h3)(long);
int f(long a,long b,long c) { long s = *(long *)(a + 0x168); h1(s); int r = h2(s,b,((c + 0x3fff) & ~0x3fffUL) + b); h3(s); return r; }
