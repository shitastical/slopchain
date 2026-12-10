struct S { unsigned char a,b,c,d,e,f; void * volatile p; } __attribute__((packed));
void f(struct S *s, void *p) { volatile unsigned char *d = (volatile unsigned char *)s; d[0]=0xff; d[1]=0x25; d[2]=0; d[3]=0; d[4]=0; d[5]=0; s->p=p; }
