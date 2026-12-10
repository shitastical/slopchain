extern long rd(long,...);
__attribute__((optimize("no-optimize-sibling-calls")))
long f(long a,long b) { long s[2] = {a,b}; return rd(0xc8,7,s); }
