/* GoldHEN 2.4b18.14 kpayload @ 0x125bb0, 23 bytes, conditional_two_calls.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
__asm__(".set a, f - 0xa0\n.set b, f - 0x32");
extern char g;
extern void a(void) __attribute__((visibility("hidden")));
extern void b(void) __attribute__((visibility("hidden")));
void f(void) { if (g) { a(); b(); } }
