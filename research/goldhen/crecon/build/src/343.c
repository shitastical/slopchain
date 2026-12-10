extern long h(long,long,long);
long f(long a,long b,long c) { if (!a) return 0; if (!*(long *)(a + 0x68) || !c || !*(long *)(a + 0x48)) { *(unsigned *)(a + 0x1c) = 0x18; return 0; } return h(a,b,c); }
