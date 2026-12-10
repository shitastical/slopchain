extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *b,unsigned long n) { return rd(0xc9,b,n); }
