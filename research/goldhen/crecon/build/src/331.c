extern void h(void*,void*,void*,unsigned long,unsigned long,int);
void f(void *a,void *b,long c,int d) { long x=c; h(a,b,&x,0,0,d); }
