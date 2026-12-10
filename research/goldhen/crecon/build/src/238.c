extern void *gp; extern char str[];
extern long g(void *,void *,void *,char *);
long f(char *p) { return g(gp,*(void **)(p + 0x38),*(void **)p,str); }
