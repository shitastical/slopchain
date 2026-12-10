/* GoldHEN 2.4b18.14 kpayload @ 0x10c92d, 855 bytes, constructor.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
#include <string.h>
extern void copy(void*,char*,unsigned long);extern char s0[];extern char s1[];
void *f(void*out){unsigned char b[0x1c8];
*(unsigned long long*)(b+0xe0)=22413939674419272ULL;
*(unsigned long long*)(b+0xe8)=28343966662010624ULL;
*(unsigned long long*)(b+0xf0)=9991511276303056ULL;
*(unsigned long long*)(b+0xf8)=10036430099269665257ULL;
*(unsigned long long*)(b+0x108)=2428747825ULL;
*(unsigned long long*)(b+0x120)=307588377941936ULL;
*(unsigned long long*)(b+0x128)=8628310126096447ULL;
*(unsigned long long*)(b+0x8)=28116303330140765ULL;
*(unsigned long long*)(b+0x10)=28137705152178940ULL;
*(unsigned long long*)(b+0x18)=28215263671628171ULL;
*(unsigned long long*)(b+0x20)=27841202084790373ULL;
*(unsigned long long*)(b+0x28)=28381689359419168ULL;
*(unsigned long long*)(b+0x30)=30026580229794517ULL;
*(unsigned long long*)(b+0x150)=33341453163382901ULL;
*(unsigned long long*)(b+0x158)=1416248286058288ULL;
*(unsigned long long*)(b+0x160)=7073514785415498ULL;
*(unsigned long long*)(b+0x168)=28013524757848412ULL;
*(unsigned long long*)(b+0x170)=27755178184902201ULL;
*(unsigned int*)(b+0x100)=2827808U;
*(unsigned int*)(b+0x134)=2008706U;
*(unsigned int*)(b+0x13c)=2010003U;
*(unsigned long long*)(b+0x180)=325824ULL;
*(unsigned long long*)(b+0x148)=4839952ULL;
*(unsigned int*)(b+0x178)=6462080U;
*(unsigned int*)(b+0x64)=31488U;
*(unsigned long long*)(b+0x40)=1740704ULL;
*(unsigned long long*)(b+0x48)=15623054ULL;
b[0x60]=5;
copy(b+0x50,s0,5);
*(unsigned long long*)(b+0x68)=1059216244851519ULL;
*(unsigned long long*)(b+0x70)=34225645195546715ULL;
*(unsigned long long*)(b+0x78)=41782932217420307ULL;
*(unsigned long long*)(b+0x80)=9979695816167559ULL;
*(unsigned long long*)(b+0x88)=41783121195669559ULL;
*(unsigned long long*)(b+0x90)=17458054219012691ULL;
b[0xa8]=8;
copy(b+0x98,s1,8);
*(unsigned int*)(b+0xac)=15373991U;
*(unsigned long long*)(b+0xb0)=25117780505465505ULL;
*(unsigned long long*)(b+0xb8)=3580860270558777ULL;
*(unsigned long long*)(b+0xc0)=17111768195633568ULL;
*(unsigned long long*)(b+0xc8)=33124918094526672ULL;
*(unsigned long long*)(b+0xd8)=17112219155368561ULL;
*(unsigned long long*)(b+0x188)=2335500136893472ULL;
*(unsigned long long*)(b+0x190)=323668735987760ULL;
*(unsigned long long*)(b+0x198)=335969521887024ULL;
*(unsigned long long*)(b+0x1a0)=275427662833280ULL;
*(unsigned long long*)(b+0x1a8)=328341659922864ULL;
*(unsigned long long*)(b+0x1b0)=340642446219456ULL;
*(unsigned long long*)(b+0x1b8)=247115238419264ULL;
*(unsigned int*)(b+0xd4)=1247615U;
*(unsigned int*)(b+0x1c0)=79472U;
memcpy(out,b,0x1c8);return out;}

