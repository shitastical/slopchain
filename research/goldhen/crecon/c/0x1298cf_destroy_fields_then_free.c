/* GoldHEN 2.4b18.14 kpayload @ 0x1298cf, 31 bytes, destroy_fields_then_free.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void destroy(void *);
extern void (*freep)(void *);
struct S { void *a; void *b; };
void f(struct S *s) { destroy(s->a); destroy(s->b); freep(s); }
