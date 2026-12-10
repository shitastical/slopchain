extern void *open2(const char *, const char *);
extern void setup(void *);
extern void finish(void *, int);
extern const char s1[], s2[];
void f(void *a) { setup(open2(s2, s1)); finish(a, 0); }
