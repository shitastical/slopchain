extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(int a,long b,long c) { return rd(0x24f,a,b,c); }
