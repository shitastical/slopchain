/* GoldHEN 2.4b18.14 kpayload @ 0x129a78, 28 bytes, bounded_array_get.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
__attribute__((section(".text.aux"))) unsigned long aux_129a61(char *p) { unsigned long i = 0; unsigned long *a = *(unsigned long **)(p + 0x18); while (a[i]) i++; return i; }
void *f(char *s, unsigned long i) {
 if (i < aux_129a61(s)) { void **a = *(void ***)(s + 0x18); __asm__("" : "+r"(a)); return a[i]; }
 return 0;
}
