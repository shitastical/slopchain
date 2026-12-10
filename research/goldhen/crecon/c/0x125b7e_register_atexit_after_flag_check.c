/* GoldHEN 2.4b18.14 kpayload @ 0x125b7e, 49 bytes, register_atexit_after_flag_check.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern char flag1, flag2;
extern char dso[];
extern void init(void);
extern char cb[];
extern int (*reg)(void (*)(void *), void *, void *);
void f(void) {
 if (flag1) init();
 flag2 = 1;
 reg((void (*)(void *))cb, 0, dso);
}
