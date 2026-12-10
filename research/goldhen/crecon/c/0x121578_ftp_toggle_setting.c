/* GoldHEN 2.4b18.14 kpayload @ 0x121578, 102 bytes, ftp_toggle_setting.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern int (*lookup)(void*,char*);
extern void *setp;
extern void cleanup(void);
extern void notify(char*);
extern unsigned char flag;
extern char s1[],s2[];
void f(char on){
 void*h;
 if(lookup(&h,s1)<0){flag=0;cleanup();if(on)notify(s2);}
 else {void(*fn)(void*,long)=(void(*)(void*,long))setp;if(flag)fn(h,1);else fn(h,0x10);}
}
