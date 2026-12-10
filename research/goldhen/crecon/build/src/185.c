extern int (*strcmp_)(const char *, const char *);
extern char str[];
struct S { char pad[0x10]; void *p; };
void f(struct S *s) {
 if (!s) return;
 if (!s->p) return;
 if (!strcmp_(s->p, str)) s->p = 0;
}
