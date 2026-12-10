extern void *lookup(void *, int, int, ...);
extern void *g(void *);
void *f(void *a, int b) {
 void *p = lookup(a, b, 0);
 if (!p) return 0;
 return g(*(void **)((char *)p + 8));
}
