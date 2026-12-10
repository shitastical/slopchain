/* GoldHEN 2.4b18.14 kpayload @ 0x118b32, 61 bytes, store_expression_then_indirect_pair.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*h)(void*,int,int),(*g)(void*,void*,int);
void f(char *a,void *b,int c) { *(int*)(a+0x37)=c-5-(int)b; h(b,5,7); g(b,a+0x36,5); }
