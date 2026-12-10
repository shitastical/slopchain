extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,unsigned long b,unsigned long c) { return rd(0xc7,a,b,c); }
