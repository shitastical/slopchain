/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_138305
 * address:    0x138305
 * size:       89 bytes, 29 instructions, 8 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_138305 @ 00138305
// undefined overlay_sub_138305()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_sub_138305(long *param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  undefined8 local_10;
  
  if (param_1 != (long *)0x0) {
    if (((long *)*param_1 != (long *)0x0) && (*(long *)*param_1 != 0)) {
      local_10 = param_3;
      lVar1 = (*ram0x0018a4a0)();
      if (lVar1 != 0) {
        lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._25_8_)(lVar1);
        if (lVar1 != 0) {
          (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._17_8_)(lVar1,param_1,&local_10,0);
        }
      }
    }
    return;
  }
  return;
}

