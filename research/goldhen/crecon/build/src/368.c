extern void *lookup(void*,void*,void*,long);
void *f(void*a,void*b,void*c,void*p4,void*d,void*p6){
 void*fn=lookup(a,b,p4,1);
 if(!fn)return 0;
 if(c)return ((void*(*)(void*,void*))fn)(c,d);
 return ((void*(*)(void*))fn)(d);
}
