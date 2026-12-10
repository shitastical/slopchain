/* GoldHEN 2.4b18.14 kpayload @ 0x11dad0, 55 bytes, notify_then_call.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char s1[];
extern void notify(char*);
extern void fn(void*,void*,void*);
void f(void*a,void*b,void*c){
 notify(s1);
 fn(a,b,c);
}
