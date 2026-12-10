extern long *h0(void);
extern long *h1(long *,long);
long f(long a,long b,long c) { long *p = h0(); if (!p) return 0; p = h1(p,c); if (!p) return 0; return *(long *)(p + 1); }
