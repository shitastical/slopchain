struct S { char *data; unsigned long len; };
extern void *(*alloc)(unsigned long, int);
extern void copy(struct S *, void *, unsigned long);
char *f(struct S *p) {
 if (!p) return 0;
 char *r = alloc(p->len + 1, 1);
 copy(p, r, p->len);
 r[p->len] = 0;
 return r;
}
