extern void *lookup(void *, void *, void *, int);
void f(void *a, void *b, void *c, void *d) {
 void (*fn)(void) = lookup(a, b, d, 0);
 if (!fn) return;
 if (c) { ((void (*)(void *))fn)(c); return; }
 fn();
}
