/* GoldHEN 2.4b18.14 kpayload @ 0x129a18, 47 bytes, destroy_optional_member_then_free.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
struct S { void *a; void *b; void *c; };
extern void destroy(void *);
extern void (*freep)(void *);
void f(struct S *p, char flag) {
 destroy(p->c);
 if (flag) freep(p->a);
 freep(p);
}
