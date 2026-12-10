extern unsigned char flag;
extern int idx;
extern void *ptr;
extern void rd(long,void*,void*,unsigned long,unsigned long);
int f(void) { char c=flag; rd(idx,ptr,&c,1,1); return 1; }
