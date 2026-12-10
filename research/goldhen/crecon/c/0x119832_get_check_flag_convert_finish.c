/* GoldHEN 2.4b18.14 kpayload @ 0x119832, 44 bytes, get_check_flag_convert_finish.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void *get(void);
extern char flag;
extern void *(*convert)(void *);
extern void finish(void *);
void f(void) { void *p = get(); if (!p || flag) return; finish(convert(p)); }
