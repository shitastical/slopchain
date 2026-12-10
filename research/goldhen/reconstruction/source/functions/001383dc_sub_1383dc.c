/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1383dc
 * address:    0x1383dc
 * size:       88 bytes, 31 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1383dc @ 001383dc
// undefined sub_1383dc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1383dc(long *param_1)

{
  long lVar1;
  code *UNRECOVERED_JUMPTABLE;
  undefined8 uVar2;
  
  if (param_1 == (long *)0x0) {
    return 0;
  }
  if (((long *)*param_1 != (long *)0x0) && (*(long *)*param_1 != 0)) {
    lVar1 = (*ram0x0018a4a0)();
    if (lVar1 != 0) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar1);
      if (lVar1 != 0) {
        UNRECOVERED_JUMPTABLE =
             (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                               (DAT_0018a9d0,lVar1);
        if (UNRECOVERED_JUMPTABLE != (code *)0x0) {
                    /* WARNING: Could not recover jumptable at 0x0013842b. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          uVar2 = (*UNRECOVERED_JUMPTABLE)(param_1);
          return uVar2;
        }
      }
    }
  }
  return 0;
}

