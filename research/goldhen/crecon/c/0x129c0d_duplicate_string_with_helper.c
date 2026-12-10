/* GoldHEN 2.4b18.14 kpayload @ 0x129c0d, 70 bytes, duplicate_string_with_helper.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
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
