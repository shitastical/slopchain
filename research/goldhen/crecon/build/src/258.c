struct S { void *a; void *b; void *c; };
extern int (*f1)(void *, void *, int);
extern void (*f2)(void *, void *, void *);
void f(struct S *p) {
 if (!p->b) return;
 f1(p->a, p->c, 7);
 f2(p->a, p->b, p->c);
}
