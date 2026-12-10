/* GoldHEN 2.4b18.14 kpayload @ 0x113ce1, 220 bytes, jailbreak_process.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
typedef unsigned long long u64;
typedef unsigned int u32;
extern u64 *prison0;
extern u64 *rootvnode;
void f(u64 param_1, u32 *param_2)
{
  u64 lVar1, lVar2;
  u32 *puVar3;
  u64 uVar4;
  if (param_1 != 0) {
    lVar1 = *(u64 *)(param_1 + 0x40);
    lVar2 = *(u64 *)(param_1 + 0x48);
    if ((lVar1 != 0) && (lVar2 != 0)) {
      puVar3 = *(u32 **)(lVar1 + 0x118);
      if (param_2 != 0) {
        param_2[0] = *(u32 *)(lVar1 + 4);
        param_2[1] = *(u32 *)(lVar1 + 8);
        param_2[2] = *(u32 *)(lVar1 + 0x14);
        param_2[3] = *puVar3;
        *(u64 *)(param_2 + 4) = *(u64 *)(lVar1 + 0x58);
        *(u64 *)(param_2 + 10) = *(u64 *)(lVar1 + 0x30);
        *(u64 *)(param_2 + 6) = *(u64 *)(lVar1 + 0x60);
        *(u64 *)(param_2 + 8) = *(u64 *)(lVar1 + 0x68);
        *(u64 *)(param_2 + 0xc) = *(u64 *)(lVar2 + 0x10);
        *(u64 *)(param_2 + 0xe) = *(u64 *)(lVar2 + 0x20);
        *(u64 *)(param_2 + 0x10) = *(u64 *)(lVar2 + 0x18);
      }
      *(u64 *)(lVar1 + 4) = 0;
      *(u32 *)(lVar1 + 0x14) = 0;
      *puVar3 = 0;
      *(u64 *)(lVar1 + 0x58) = 0x3801000000000013ULL;
      uVar4 = *prison0;
      *(u64 *)(lVar1 + 0x60) = 0xffffffffffffffffULL;
      *(u64 *)(lVar1 + 0x68) = 0xffffffffffffffffULL;
      *(u64 *)(lVar1 + 0x30) = uVar4;
      uVar4 = *rootvnode;
      *(u64 *)(lVar2 + 0x20) = uVar4;
      *(u64 *)(lVar2 + 0x18) = uVar4;
      *(u64 *)(lVar2 + 0x10) = uVar4;
    }
  }
}
