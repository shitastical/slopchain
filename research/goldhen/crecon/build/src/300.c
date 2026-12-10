extern void h(void*);
extern void (*g)(void*,void*,long);
void f(void *a,void *b,void *c) { h(a); g((char*)a+0xf0,c,16); }
