extern long g(void *,unsigned long);
long f(void *p,unsigned long n) { if (!p || !n) return 1; return g(p,n); }
