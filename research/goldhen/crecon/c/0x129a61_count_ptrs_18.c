/* GoldHEN 2.4b18.14 kpayload @ 0x129a61, 23 bytes, count_ptrs_18.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
unsigned long f(char *p) { unsigned long i = 0;
  unsigned long *a = *(unsigned long **)(p + 0x18);
  while (a[i]) i++; return i; }
