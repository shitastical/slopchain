extern char s1[],s2[],s3[],s4[];
extern void h(void*,char*,char*);
void f(void *a) { h(a,s2,s1); h(a,s4,s3); }
