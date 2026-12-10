extern void *lookup(void *, void *, void *);
extern int (*fn)(void *);
char f(void *a, void *b, void *c, int *out) {
 void *p = lookup(a, b, c);
 if (!p) return 0;
 *out = fn(p);
 return 1;
}
