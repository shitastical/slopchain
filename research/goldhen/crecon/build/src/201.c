extern int g;
extern void (*h)(int);
void f(void) { int x=g; if(x>=0) h(x); }
