/* GoldHEN 2.4b18.14 kpayload @ 0x100384, 29 bytes, list_find.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *gp;
void *f(void *x) { if (!x) return 0; void *n = *(void **)gp;
  while (n) { if (*(void **)((char *)n + 0x20) == x) break; n = *(void **)n; }
  return n; }
