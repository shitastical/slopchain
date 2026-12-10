extern void (*h)();
extern char s1[],s2[];
void f(void *a,void *b) { h(b,0x100,s2,s1,a); }
