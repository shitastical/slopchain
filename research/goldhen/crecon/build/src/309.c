struct S { void *p; unsigned long a, b; };
void f(struct S *s, unsigned long n) { s->a += n; if (s->a >= s->b) s->a = s->b - 1; }
