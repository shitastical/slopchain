extern void *lookup(char*);
extern void h(void*,void*,unsigned long);
extern char s1[],s2[];
void f(void) { h(lookup(s1),s2,(unsigned long)0x4d<<29); }
