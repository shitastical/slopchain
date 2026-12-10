extern void *lookup(char*);
extern void h(void*,void*,long,long,long);
extern char s1[],s2[];
extern int n;
void f(void) { void *p=lookup(s1); h(p,s2,n,(unsigned long)0x4d<<29,0); }
