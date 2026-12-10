/* GoldHEN 2.4b18.14 kpayload @ 0x1025f8, 140 bytes, goldhen_init.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64;
extern int KSDK(); extern void (*pause)(char*,int); extern int SYSCALL(); extern int FAKEPKG(); extern int FAKESELF(); extern int SHELLCORE(); extern int CUSTOM(); extern int INSTPAT(); extern void NOTIFY(char*,int); extern int KLOG(); extern int FTP(); extern int PAYLOAD(); extern int MENU(); extern int PRELOAD(); extern int (*printf)(char*,...);
extern char GOLD[], LOADED[], DONE[];
int f(){ KSDK(); pause(GOLD,500); SYSCALL(); FAKEPKG(); FAKESELF(); SHELLCORE(); CUSTOM(); INSTPAT(); NOTIFY(LOADED,0); KLOG(); FTP(); PAYLOAD(); MENU(); PRELOAD(); printf(DONE); return 0; }

