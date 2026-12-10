/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12bea8
 * address:    0x12bea8
 * size:       107 bytes, 35 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12bea8 @ 0012bea8
// undefined sub_12bea8()


undefined8 sub_12bea8(undefined8 param_1,long param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  
  lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)();
  if (param_2 < 0) {
    return 0;
  }
  if ((param_2 != lVar2) &&
     (iVar1 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(param_1,param_2,0),
     iVar1 != 0)) {
    return 0;
  }
                    /* WARNING: Could not recover jumptable at 0x0012bef1. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar3 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._48_8_)(param_3,1,param_4,param_1);
  return uVar3;
}

