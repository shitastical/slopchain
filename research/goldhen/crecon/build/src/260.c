extern void init(void*);
extern void (*hook)(void*,void*);
void f(void *o) { init(o); hook(*(void**)((char*)o+8),*(void**)((char*)o+0x10)); }
