/* GoldHEN 2.4b18.14 kpayload @ 0x18c8a8, 12 bytes, tail_call_immediate_0x88.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern long FUN_00192e0e(void);
long f(void)
{
 __asm__ volatile("mov $136,%rax");
 return FUN_00192e0e();
}
