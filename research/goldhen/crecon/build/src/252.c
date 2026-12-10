extern void *(*f1)(void *);
extern void *(*f2)(void *);
extern void *(*f3)(void *, int, int, int);
void *f(void *a) {
 if (!a) return 0;
 void *p = f1(a);
 if (!p) return 0;
 void *q = f2(p);
 if (!q) return 0;
 return f3(q, 0, 0, 0);
}
