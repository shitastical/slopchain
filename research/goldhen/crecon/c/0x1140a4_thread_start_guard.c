/* GoldHEN 2.4b18.14 kpayload @ 0x1140a4, 78 bytes, thread_start_guard.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned char flag;
extern void *src;
extern void *dst;
extern void (*sched)(void*,long,void*,void*,char*);
extern void thread(void) __attribute__((visibility("hidden")));
extern char name[];
void f(void){
 if(flag)return;
 char local[8];
 flag=1;
 dst=src;
 sched(local,0,thread,&dst,name);
}
