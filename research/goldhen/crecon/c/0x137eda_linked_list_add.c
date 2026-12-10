/* GoldHEN 2.4b18.14 kpayload @ 0x137eda, 128 bytes, linked_list_add.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64;
extern void *alloc(u64);
void f(u64 *h,u64 data){u64*n;if(!*h){n=alloc(0x18);*h=n;n[2]=data;n[0]=0;n[1]=0;}else if(*h==h[1]){n=alloc(0x18);u64*old=(u64*)*h;h[1]=n;n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;return;}else{n=alloc(0x18);u64*old=(u64*)h[1];n[2]=data;n[0]=0;n[1]=(u64)old;*old=(u64)n;}h[1]=n;}
