extern void *h(char*,char*);
extern void g(void*);
extern char s1[],s2[];
void f(void) { g(h(s1,s2)); }
