extern char *lookup(char *, const char *);
extern const char s[];
char f(char *p) { if (!p) return 0; return lookup(p, s) != 0; }
