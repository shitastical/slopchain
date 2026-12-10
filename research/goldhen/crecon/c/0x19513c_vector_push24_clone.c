/* GoldHEN 2.4b18.14 kpayload @ 0x19513c, 139 bytes, vector_push24_clone.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct V { void *data; int count; };
struct E { char *s; void *p; int z; };
extern void *(*realloc_ptr)(void *, unsigned long);
extern unsigned long (*strlen_ptr)(const char *);
extern void *(*alloc_ptr)(unsigned long);
extern char *(*strcpy_ptr)(char *, const char *);
struct E *f(struct V *v, const char *s) {
 if (v->count % 10 == 0) v->data = realloc_ptr(v->data, (long)(v->count + 10) * 0x18);
 int idx = v->count; v->count = idx + 1;
 struct E *e = (struct E *)((char *)v->data + (long)idx * 0x18);
 e->z = 0; e->s = alloc_ptr(strlen_ptr(s) + 1);
 strcpy_ptr(e->s, s); e->p = alloc_ptr(0xa0); return e; }
