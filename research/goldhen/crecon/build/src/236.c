extern void (*h)(void*);
void f(void *p) { if(p) h(p); }
