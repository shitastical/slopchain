extern int get(unsigned char);
extern void notify(char*);
extern void next(void*,void*,void*);
extern unsigned char g; extern char s[];
void f(void*a,void*b,void*c){int v=get(g);int y=g;if(v!=y){g=v!=0;notify(s);}next(a,b,c);}
