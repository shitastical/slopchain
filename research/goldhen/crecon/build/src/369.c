extern void *lookup(void *, void *, void *, int);
float f(void *a, void *b, void *c, void *d) {
 float (*fn)(void) = lookup(a, b, d, 0);
 if (!fn) return 0.0f;
 if (c) return ((float (*)(void *))fn)(c);
 return fn();
}
