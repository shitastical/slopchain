/* GoldHEN 2.4b18.14 kpayload @ 0x115388, 54 bytes, memset_then_init_fields.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void (*memset_)(void *, int, unsigned long);
struct S { char pad[0x100]; unsigned char a; char pad2[7]; unsigned long b; unsigned char c; };
void f(struct S *s) {
 if (!s) return;
 memset_(s, 0, 0x100);
 s->c = 0;
 s->b = 0;
 s->a = 0xff;
}
