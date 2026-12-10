extern void *lookup(void*,void*,void*,long);
void f(void*a,void*b,void*c,void*p4,int d,void*p6){
 void*fn=lookup(a,b,p4,1);
 if(!fn)return;
 if(c)((void(*)(void*,int))fn)(c,d);
 else ((void(*)(int))fn)(d);
}
