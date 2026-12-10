char *f(const char *s, int c) { char *r = 0; for (; *s; s++) if (*s == c) r = (char *)s; return r; }
