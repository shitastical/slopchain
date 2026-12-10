extern void (*h)(void*);
void f(void *o) { h(*(void**)((char*)o+8)); h(o); }
