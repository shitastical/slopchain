extern void *(*a)(void*), *(*b)(void*), *(*c)(void*,void*);
extern void *g;
void *f(void*p){void*x;void*y;void*z;if(!p)return 0;x=*(void**)p;if(!x)return 0;y=*(void**)x;if(!y)return 0;y=a(y);if(!y)return 0;z=b(y);if(!z)return 0;z=c(g,z);if(!z)return 0;return ((void*(*)(void*))z)(p);}
