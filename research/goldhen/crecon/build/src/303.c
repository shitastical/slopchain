__attribute__((section(".text.aux"))) char aux(char c, const char *s) { while (*s) if (*s++ == c) return 1; return 0; }
extern char str[];
char *f(char *s) { while (*s) { if (!aux(*s, str)) return s; s++; } return 0; }
