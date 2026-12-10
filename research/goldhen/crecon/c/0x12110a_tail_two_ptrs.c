/* GoldHEN 2.4b18.14 kpayload @ 0x12110a, 23 bytes, tail_two_ptrs.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char a[], b[];
extern void g(char *, char *);
void f(void) { g(b, a); }
