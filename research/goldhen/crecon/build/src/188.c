struct big { unsigned long v[4]; };
extern void init(struct big *, const char *);
extern unsigned char use(int, struct big);
int f(const char *s) { struct big b; init(&b, s); return use(1, b); }
