/* GoldHEN 2.4b18.14 kpayload @ 0x198884, 13 bytes, syscall_stub.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
long f(long a,long b,long c,long d)
{
 register long rax __asm__("rax");
 __asm__ volatile("xor %%rax,%%rax\n\tmov %%rcx,%%r10\n\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");
 return rax;
}
