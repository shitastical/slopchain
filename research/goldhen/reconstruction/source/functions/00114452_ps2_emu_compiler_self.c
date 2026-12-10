/*
 * GoldHEN 2.4b18.14 reconstruction -- ps2_emu_compiler_self
 * address:    0x114452
 * size:       178 bytes, 53 instructions, 10 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ps2-emu-compiler.self' is referenced only from this function)
 * evidence:   ps2-emu-compiler.self
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ps2_emu_compiler_self @ 00114452
// undefined ps2_emu_compiler_self()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 ps2_emu_compiler_self(void)

{
  int iVar1;
  long lVar2;
  undefined4 uVar3;
  long lVar4;
  ulong uVar5;
  ulong local_30 [2];
  
  sub_11b22d(0,local_30);
  uVar3 = 0xffffffff;
  if (local_30[0] != 0) {
    lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(local_30[0] * 0x34);
    sub_11b22d(lVar2,local_30);
    lVar4 = lVar2;
    for (uVar5 = 0; uVar5 < local_30[0]; uVar5 = uVar5 + 1) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (lVar4,s_ps2_emu_compiler_self_00184f86);
      if (iVar1 != 0) {
        iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (lVar4 + 0x24,s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_);
        if (iVar1 == 0) {
          s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_ =
               (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(lVar4);
          uVar3 = *(undefined4 *)(lVar4 + 0x20);
          goto LAB_001144ee;
        }
      }
      lVar4 = lVar4 + 0x34;
    }
    uVar3 = 0xffffffff;
LAB_001144ee:
    (*ram0x0018a690)(lVar2);
  }
  return uVar3;
}

