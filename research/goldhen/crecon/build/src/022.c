typedef unsigned long long u64; typedef unsigned int u32;
extern u64 ALLOC(u32); extern long LSEEK(u32,u64,int,u64); extern long READ(u32,void*,u32,u64);
unsigned f(u64 d,u32 fd,u64*out,u64 off,u64 sz,u64 x){ if(!out) return -1; u64 p=ALLOC(sz); unsigned r=-1; if(p){ LSEEK(fd,off,0,d); READ(fd,(void*)p,sz,d); *out=p; r=0; } return r; }
