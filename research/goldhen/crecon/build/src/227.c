extern void *(*memsetp)(void*,int,unsigned long);
extern void h(int,void*);
void f(int x) { long buf; memsetp(&buf,0,8); buf=x; h(10,&buf); }
