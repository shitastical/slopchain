extern void *lookup(void *, void *, void *, int);
void *f(void *a, void *b, void *c, void *d) {
 void *(*fn)(void) = lookup(a, b, d, 0);
 if (!fn) return 0;
 if (c) return ((void *(*)(void *))fn)(c);
 return fn();
}
