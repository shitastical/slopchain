extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(void *a,unsigned long b) { return rd(0x252,a,0,b,0); }
