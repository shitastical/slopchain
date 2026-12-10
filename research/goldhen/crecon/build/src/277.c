extern void (*h)(long,char*);
extern char s[];
void f(void) { h(14,s); }
