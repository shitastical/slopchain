extern long FUN_00192e0e(void);
long f(void)
{
 __asm__ volatile("mov $21,%rax");
 return FUN_00192e0e();
}
