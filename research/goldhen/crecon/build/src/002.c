typedef long long s64;
extern int (*GETSELF)(int*,s64*);
int f(int*p){ int r=0; if(p && *p==2){ s64 v; if(!GETSELF(p,&v)) r=*(s64*)(v+8)==1; } return r; }
