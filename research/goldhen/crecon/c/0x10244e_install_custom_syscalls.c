/* GoldHEN 2.4b18.14 kpayload @ 0x10244e, 197 bytes, install_custom_syscalls.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64;
extern void SET(int,u64,int); extern void* KEXEC; extern int STATE; extern char H1[],H2[],H3[],H4[],H5[],H6[];
int f(){ register u64 x __asm__("rax"); __asm__("mov %%cr0,%0":"=a"(x)); x&=~0x10000UL; __asm__("mov %0,%%cr0"::"a"(x)); STATE=1; SET(0xb,(u64)KEXEC,2); SET(0xc5,(u64)H1,8); SET(0xc6,(u64)H2,8); SET(0xc7,(u64)H3,8); SET(0xc8,(u64)H4,8); SET(0xc9,(u64)H5,8); SET(0x1f4,(u64)H6,8); __asm__("mov %%cr0,%0":"=a"(x)); x|=0x10000UL; __asm__("mov %0,%%cr0"::"a"(x)); return 0; }
