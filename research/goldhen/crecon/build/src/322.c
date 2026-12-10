struct S { char *data; unsigned long len; };
extern void *(*alloc)(unsigned long);
extern void *(*copy)(void *, const void *, unsigned long);
char *f(struct S *p) {
 char *r = alloc(p->len + 1);
 copy(r, p->data, p->len);
 r[p->len] = 0;
 return r;
}
