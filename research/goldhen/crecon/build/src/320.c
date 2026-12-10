struct B { void *p; unsigned long n; };
extern void *(*memcpy_ptr)(void *, const void *, unsigned long);
void *f(struct B *b, void *dst, unsigned long n) {
 if (b) { if (n > b->n) n = b->n;
 return memcpy_ptr(dst, b->p, n); } }
