/* GoldHEN 2.4b18.14 kpayload @ 0x103306, 53 bytes, init_calls_then_process_exec.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void f1();
extern void f2();
extern char cb[];
extern char name[];
extern long g(long, const char *, void *, long, long, long);
void f(void) {
 f1();
 f2();
 g(0, name, cb, 0, 0, 20000);
}
