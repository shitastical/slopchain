extern char *g;
extern int idx;
extern void h(long,char*,char*,int,int);
long f(unsigned char a,unsigned char b) { char t=b; h(idx,g+a+1,&t,1,1); return 1; }
