/* GoldHEN 2.4b18.14 kpayload @ 0x129be9, 36 bytes, bounded_memcpy.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct B { void *p; unsigned long n; };
extern void *(*memcpy_ptr)(void *, const void *, unsigned long);
void *f(struct B *b, void *dst, unsigned long n) {
 if (b) { if (n > b->n) n = b->n;
 return memcpy_ptr(dst, b->p, n); } }
