/* GoldHEN 2.4b18.14 kpayload @ 0x135123, 45 bytes, state_guard.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long h(long,long,long);
long f(long a,long b,long c) { if (!a) return 0; if (!*(long *)(a + 0x68) || !c || !*(long *)(a + 0x48)) { *(unsigned *)(a + 0x1c) = 0x18; return 0; } return h(a,b,c); }
