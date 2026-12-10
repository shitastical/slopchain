__attribute__((section(".text.aux"))) char *aux_105ed7(char *s, int c) { char *r = 0; for (; *s; s++) if (*s == c) r = s; return r; }
char *f(char *s) { char *p = aux_105ed7(s, '/'); return p ? p + 1 : s; }
