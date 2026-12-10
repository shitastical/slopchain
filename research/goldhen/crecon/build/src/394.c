extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(int a,long b,long c) { rd(0x24f,a,b,c); }
