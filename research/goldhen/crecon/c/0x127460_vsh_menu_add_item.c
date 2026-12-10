/* GoldHEN 2.4b18.14 kpayload @ 0x127460, 139 bytes, vsh_menu_add_item.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *DAT;
extern char s1[],s2[],s3[],s4[],s5[];
extern void *fn1(void*,char*,char*);
extern void *fn2(void*,char*);
extern char *fmt(char*,...);
extern void fn3(void*,void*,void*,char*,void*,void*);
void f(void*arg,char*name){
 void*o=fn1(DAT,s1,s2);
 void*i=fn2(o,s3);
 if(!i)return;
 if(!name)name=s5;
 char*m=fmt(name);
 fn3(DAT,o,i,s4,arg,m);
}
