/* GoldHEN 2.4b18.14 kpayload @ 0x12bf13, 56 bytes, copy_string_bounded_no_terminator.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *(*alloc)(unsigned long, int);
char *f(char *src, unsigned long max) {
 char *r = alloc(max + 1, 1);
 if (!r) return 0;
 unsigned long i;
 __asm__("" : "=r"(i) : "0"(0UL));
 while (i != max) {
  char c = src[i];
  if (!c) break;
  r[i] = c;
  i++;
 }
 return r;
}
