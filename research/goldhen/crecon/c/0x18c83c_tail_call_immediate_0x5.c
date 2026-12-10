/* GoldHEN 2.4b18.14 kpayload @ 0x18c83c, 12 bytes, tail_call_immediate_0x5.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long FUN_00192e0e(void);
long f(void)
{
 __asm__ volatile("mov $5,%rax");
 return FUN_00192e0e();
}
