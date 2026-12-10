__asm__(".set a, f - 0xa0\n.set b, f - 0x32");
extern char g;
extern void a(void) __attribute__((visibility("hidden")));
extern void b(void) __attribute__((visibility("hidden")));
void f(void) { if (g) { a(); b(); } }
