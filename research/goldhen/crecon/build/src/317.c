unsigned long f(char *p) { unsigned long i = 0;
  unsigned long *a = *(unsigned long **)(p + 0x10);
  while (a[i]) i++; return i; }
