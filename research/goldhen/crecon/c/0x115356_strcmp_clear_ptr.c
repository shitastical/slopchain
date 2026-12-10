/* GoldHEN 2.4b18.14 kpayload @ 0x115356, 50 bytes, strcmp_clear_ptr.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*strcmp_)(const char *, const char *);
extern char str[];
struct S { char pad[0x10]; void *p; };
void f(struct S *s) {
 if (!s) return;
 if (!s->p) return;
 if (!strcmp_(s->p, str)) s->p = 0;
}
