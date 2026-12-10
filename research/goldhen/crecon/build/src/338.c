extern int handler(void *, void *, void *, void *, void *, unsigned short,
 int, void *, int, int, int, int, int, int);
int f(void *a, void *b, void *c, void *d, void *e, unsigned short f,
 int g, void *h, int i) {
 return handler(a, b, c, d, e, f, g, h, i, 0, 0, 0, 0, 0);
}
