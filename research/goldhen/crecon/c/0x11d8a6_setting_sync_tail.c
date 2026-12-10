/* GoldHEN 2.4b18.14 kpayload @ 0x11d8a6, 81 bytes, setting_sync_tail.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int get(unsigned char);
extern void notify(char*);
extern void next(void*,void*,void*);
extern unsigned char g; extern char s[];
void f(void*a,void*b,void*c){int v=get(g);int y=g;if(v!=y){g=v!=0;notify(s);}next(a,b,c);}
