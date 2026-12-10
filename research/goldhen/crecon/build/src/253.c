extern void *lookup(char *, const char *);
extern const char s[];
extern int (*usleepp)(unsigned int);
void *f(char *a, int n) {
 while (n > 0) { void *p = lookup(a, s); if (p) return p; usleepp(500); n--; }
 return 0;
}
