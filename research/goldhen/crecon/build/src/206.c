extern void *gp;
extern long g(void *,long);
long f(long x) { return g(gp,x); }
