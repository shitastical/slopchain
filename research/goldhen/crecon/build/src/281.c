extern void *g1, *g2, *g3;
extern void h(void *);
extern void k(void *);
void f(void) {
 void *p = g1;
 if (p) { h(p); k(p); }
 p = g2;
 if (p) { h(p); k(p); }
 p = g3;
 if (p) { h(p); k(p); }
}
