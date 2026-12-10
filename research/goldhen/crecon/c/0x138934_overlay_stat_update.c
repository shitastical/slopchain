/* GoldHEN 2.4b18.14 kpayload @ 0x138934, 111 bytes, overlay_stat_update.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern float getf(int*,unsigned char);
extern void *fmt(char*,int,...);
extern void set(char*,char*,int,float,float);
extern unsigned char enabled,value,override_flag,override_val;
extern char fmtstr[],tag[]; extern int temp;
void f(int*ctx){if(!enabled)return;unsigned char v=override_flag;if(v)v=override_val;value=v;float x=getf(ctx,v);void*s=fmt(fmtstr,temp);set(tag,s,value,x,0.0f);}
