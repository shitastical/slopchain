extern long g;
extern void *(*h)(long,void*);
void *f(void *p) { if(!p) return 0; return h(g,p); }
