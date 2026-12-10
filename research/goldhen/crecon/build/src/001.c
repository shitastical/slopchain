extern void *gp;
void *f(void *x) { if (!x) return 0; void *n = *(void **)gp;
  while (n) { if (*(void **)((char *)n + 0x20) == x) break; n = *(void **)n; }
  return n; }
