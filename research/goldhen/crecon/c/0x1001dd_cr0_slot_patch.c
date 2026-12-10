/* GoldHEN 2.4b18.14 kpayload @ 0x1001dd, 66 bytes, cr0_slot_patch.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern unsigned char *g;
extern void *saved;
extern char handler[];
static inline unsigned long read_cr0(void) {
 unsigned long v; __asm__ volatile("mov %%cr0,%0" : "=r"(v));
 return v; }
static inline void write_cr0(unsigned long v) {
 __asm__ volatile("mov %0,%%cr0" :: "r"(v)); }
int f(void) {
 unsigned long cr0 = read_cr0(); cr0 &= ~0x10000UL;
 write_cr0(cr0); unsigned char *p = g;
 void *old = *(void **)(p + 0x6ed8);
 *(void **)(p + 0x6ed8) = handler; saved = old;
 cr0 = read_cr0(); cr0 |= 0x10000UL; write_cr0(cr0);
 return 0; }
