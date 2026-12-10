extern char s1[];
extern void notify(char*);
extern void fn(void*,void*,void*);
void f(void*a,void*b,void*c){
 notify(s1);
 fn(a,b,c);
}
