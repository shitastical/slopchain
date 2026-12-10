/* GoldHEN 2.4b18.14 kpayload @ 0x129aca, 32 bytes, bounded_array_get_member.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
__attribute__((section(".text.aux"))) unsigned long aux_129a94(char *p) { unsigned long i = 0; unsigned long *a = *(unsigned long **)(p + 0x10); while (a[i]) i++; return i; }
unsigned long f(char *s, unsigned long i) {
 if (i < aux_129a94(s)) { unsigned long **a = *(unsigned long ***)(s + 0x10); __asm__("" : "+r"(a)); return a[i][1]; }
 return 0;
}
