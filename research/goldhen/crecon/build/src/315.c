unsigned long f(char *p) { unsigned long i = 0;
  unsigned long *a = *(unsigned long **)(p + 0x18);
  while (a[i]) i++; return i; }
