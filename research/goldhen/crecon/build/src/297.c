extern long h0(long,long,char *);
extern long h1(void);
extern long g1,g2;
extern char str[];
void f(long *p) { *(long *)((char *)p + 0x10) = h0(g1,g2,str + 6); *(long *)((char *)p + 8) = h1(); }
