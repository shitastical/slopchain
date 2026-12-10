/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_11e7be
 * address:    0x11e7be
 * size:       72 bytes, 25 instructions, 7 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_11e7be @ 0011e7be
// undefined overlay_sub_11e7be()


long overlay_sub_11e7be(undefined8 param_1,long param_2,undefined8 param_3,undefined4 param_4)

{
  long lVar1;
  long lVar2;
  
  if (param_2 == 0) {
    return 0;
  }
  lVar1 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._37_8_)(param_2,param_3,param_4);
  if (lVar1 == 0) {
    lVar2 = 0;
  }
  else {
    lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)(DAT_0018a9d0,lVar1);
    if (lVar2 == 0) {
                    /* WARNING: Could not recover jumptable at 0x0011e7fb. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      lVar1 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._26_8_)(lVar1);
      return lVar1;
    }
  }
  return lVar2;
}

