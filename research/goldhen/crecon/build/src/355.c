extern void *lookup(void*,void*,void*,long);
void *f(void*a,void*b,void*c,void*p4,int d,void*p6){
 void*fn=lookup(a,b,p4,1);
 if(!fn)return 0;
 if(c)return ((void*(*)(void*,int))fn)(c,d);
 return ((void*(*)(int))fn)(d);
}
