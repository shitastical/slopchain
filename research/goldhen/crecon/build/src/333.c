extern void (*h)(void*,long,long);
void f(void *p) { if(p) h(p,0,0x70); }
