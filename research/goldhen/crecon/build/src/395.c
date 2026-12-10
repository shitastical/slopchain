extern void rd(long,...);
__attribute__((optimize("O2","no-optimize-sibling-calls"),aligned(1)))
void f(void *a,unsigned long b) { rd(0x252,a,0,b,0); }
