extern void *(*h)(void*);
void *f(void *p) { if(!p) return 0; return h(p); }
