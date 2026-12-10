/* GoldHEN 2.4b18.14 kpayload @ 0x12a2e6, 61 bytes, duplicate_string_fields.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { char *data; unsigned long len; };
extern void *(*alloc)(unsigned long);
extern void *(*copy)(void *, const void *, unsigned long);
char *f(struct S *p) {
 char *r = alloc(p->len + 1);
 copy(r, p->data, p->len);
 r[p->len] = 0;
 return r;
}
