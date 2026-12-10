/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12bcfb
 * address:    0x12bcfb
 * size:       122 bytes, 43 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12bcfb @ 0012bcfb
// undefined sub_12bcfb()


undefined1  [16]
sub_12bcfb(long param_1,long param_2,undefined8 param_3,undefined8 param_4,undefined8 param_5,
            ulong param_6)

{
  int iVar1;
  long lVar2;
  undefined1 auVar3 [16];
  
  lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)
                    (*(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70));
  param_2 = param_2 + *(long *)(*(long *)(param_1 + 0x68) + 0x78);
  if (-1 < param_2) {
    if (param_2 != lVar2) {
      iVar1 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)
                        (*(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70),param_2,0);
      if (iVar1 != 0) goto LAB_0012bd64;
    }
                    /* WARNING: Could not recover jumptable at 0x0012bd5e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    auVar3 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._35_8_)
                       (param_3,1,param_4,*(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70),param_6)
    ;
    return auVar3;
  }
LAB_0012bd64:
  *(undefined4 *)(param_1 + 0x1c) = 0x16;
  auVar3._8_8_ = 0;
  auVar3._0_8_ = param_6;
  return auVar3 << 0x40;
}

