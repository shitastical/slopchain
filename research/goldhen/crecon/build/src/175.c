extern long g(void *);
long f(char *p) { return g(*(void **)(p + 8)); }
