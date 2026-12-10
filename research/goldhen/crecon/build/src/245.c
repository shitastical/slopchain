extern void *alloc(unsigned long);
extern void *g;
extern void reg(void*,void*,void*);
struct S { int x; void *b; char flag; char pad[7]; void *e; void *fp; void *d; };
void f(void*a,void*b,int c,void*d,void*e,void*fp){struct S*s=alloc(0x30);s->b=b;s->x=c;s->flag=1;s->e=e;s->fp=fp;s->d=d;reg(g,a,s);}
