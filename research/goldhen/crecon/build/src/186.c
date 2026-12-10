extern void (*memset_)(void *, int, unsigned long);
struct S { char pad[0x100]; unsigned char a; char pad2[7]; unsigned long b; unsigned char c; };
void f(struct S *s) {
 if (!s) return;
 memset_(s, 0, 0x100);
 s->c = 0;
 s->b = 0;
 s->a = 0xff;
}
