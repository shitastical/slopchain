extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,int b) { return rd(0xf,a,b); }
