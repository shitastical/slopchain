extern long h(int,int,int);
extern void g(void*,char*,long);
extern char s[];
void f(void **a,int b,int c,int d) { long x=h(b,c,d); g(*a,s,x); }
