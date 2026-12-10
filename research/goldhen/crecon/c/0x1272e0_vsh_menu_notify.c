/* GoldHEN 2.4b18.14 kpayload @ 0x1272e0, 113 bytes, vsh_menu_notify.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *DAT;
extern char s1[],s2[],s3[],s4[];
extern void *fn1(void*,char*,char*);
extern void *fn2(void*,char*);
extern char *fmt(char*,...);
extern void fn5(void*,void*,void*,char*,char*);
void f(char*msg){
 void*o=fn1(DAT,s1,s2);
 void*i=fn2(o,s3);
 if(!i)return;
 char*m=fmt(msg);
 fn5(DAT,o,i,s4,m);
}
