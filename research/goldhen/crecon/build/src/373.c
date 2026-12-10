extern void *lookup(void*,void*,void*,long);
void f(void*a,void*b,void*c,void*p4,void*p5,void*p6){
 void*fn=lookup(a,b,p4,2);
 if(!fn)return;
 if(c)((void(*)(void*,void*,void*))fn)(c,p5,p6);
 else ((void(*)(void*,void*))fn)(p5,p6);
}
