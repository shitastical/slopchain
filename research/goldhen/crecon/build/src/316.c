__attribute__((section(".text.aux"))) unsigned long aux_129a61(char *p) { unsigned long i = 0; unsigned long *a = *(unsigned long **)(p + 0x18); while (a[i]) i++; return i; }
void *f(char *s, unsigned long i) {
 if (i < aux_129a61(s)) { void **a = *(void ***)(s + 0x18); __asm__("" : "+r"(a)); return a[i]; }
 return 0;
}
