/* GoldHEN 2.4b18.14 kpayload @ 0x1206a6, 19 bytes, null_guard_byte.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void g(void *,unsigned char);
void f(void *p,unsigned char n) { if (p) g(p,n); }
