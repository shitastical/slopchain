/* GoldHEN 2.4b18.14 kpayload @ 0x118af8, 57 bytes, store_then_indirect_pair.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(void*,int,int),(*g)(void*,void*,int);
void f(char *a,void *b,long c) { *(long*)(a+0x2e)=c; h(b,0xe,7); g(b,a+0x28,0xe); }
