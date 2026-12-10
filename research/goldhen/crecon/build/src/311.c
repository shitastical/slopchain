extern void destroy(void *);
extern void (*freep)(void *);
struct S { void *a; void *b; };
void f(struct S *s) { destroy(s->a); destroy(s->b); freep(s); }
