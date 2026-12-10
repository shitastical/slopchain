struct S { void *a; void *b; void *c; };
extern void destroy(void *);
extern void (*freep)(void *);
void f(struct S *p, char flag) {
 destroy(p->c);
 if (flag) freep(p->a);
 freep(p);
}
