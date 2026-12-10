/* GoldHEN 2.4b18.14 kpayload @ 0x1297d5, 25 bytes, buffer_account.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { void *p; unsigned long a, b; };
void f(struct S *s, unsigned long n) { s->a += n; if (s->a >= s->b) s->a = s->b - 1; }
