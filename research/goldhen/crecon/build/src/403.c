struct V { void *pad; void *data; int count; };
struct E { char *a; char *b; };
extern void *(*realloc_ptr)(void *, unsigned long);
extern unsigned long (*strlen_ptr)(const char *);
extern void *(*alloc_ptr)(unsigned long);
extern char *(*strcpy_ptr)(char *, const char *);
void f(struct V *v, const char *s1, const char *s2) {
 if (v->count % 10 == 0) v->data = realloc_ptr(v->data, (long)(v->count + 10) << 4);
 int idx = v->count; v->count = idx + 1;
 struct E *e = (struct E *)((char *)v->data + (long)idx * 0x10);
 e->a = alloc_ptr(strlen_ptr(s1) + 1);
 e->b = alloc_ptr(strlen_ptr(s2) + 1);
 strcpy_ptr(e->a, s1); strcpy_ptr(e->b, s2); }
