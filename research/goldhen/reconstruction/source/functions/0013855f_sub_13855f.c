/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_13855f
 * address:    0x13855f
 * size:       106 bytes, 33 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_13855f @ 0013855f
// undefined sub_13855f()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_13855f(undefined4 param_1,long param_2,long param_3,undefined8 param_4)

{
  long lVar1;
  code *UNRECOVERED_JUMPTABLE_00;
  
  if (param_2 != 0) {
    lVar1 = (*ram0x0018a4a0)(param_2,param_4);
    if (lVar1 != 0) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._25_8_)(lVar1);
      if (lVar1 != 0) {
        UNRECOVERED_JUMPTABLE_00 =
             (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                               (DAT_0018a9d0,lVar1);
        if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
          if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x001385ba. Too many branches */
                    /* WARNING: Treating indirect jump as call */
            (*UNRECOVERED_JUMPTABLE_00)(param_1,param_3);
            return;
          }
                    /* WARNING: Could not recover jumptable at 0x001385c1. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          (*UNRECOVERED_JUMPTABLE_00)(param_1);
          return;
        }
      }
    }
  }
  return;
}

