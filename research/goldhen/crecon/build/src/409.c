long f(long a,long b,long c,long d)
{
 register long rax __asm__("rax");
 __asm__ volatile("xor %%rax,%%rax\n\tmov %%rcx,%%r10\n\tsyscall" : "=a"(rax) :: "rcx","r10","r11","memory");
 return rax;
}
