/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1384c3
 * address:    0x1384c3
 * size:       71 bytes, 24 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1384c3 @ 001384c3
// undefined sub_1384c3()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1384c3(long param_1,long param_2,undefined8 param_3)

{
  long lVar1;
  undefined8 local_10;
  
  if (param_1 == 0) {
    return 0;
  }
  if ((param_2 != 0) &&
     (lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(param_1,param_3),
     lVar1 != 0)) {
    (*ram0x0018a408)(param_2,lVar1,&local_10);
    return local_10;
  }
  return 0;
}

