/* GoldHEN 2.4b18.14 kpayload @ 0x18c8cc, 12 bytes, tail_call_immediate_0xbd.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long FUN_00192e0e(void);
long f(void)
{
 __asm__ volatile("mov $189,%rax");
 return FUN_00192e0e();
}
