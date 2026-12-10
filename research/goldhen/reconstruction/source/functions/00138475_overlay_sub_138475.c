/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_138475
 * address:    0x138475
 * size:       78 bytes, 26 instructions, 7 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_138475 @ 00138475
// undefined overlay_sub_138475()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 overlay_sub_138475(long *param_1)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 local_10;
  
  if (param_1 != (long *)0x0) {
    uVar2 = 0;
    if (((long *)*param_1 != (long *)0x0) && (lVar1 = *(long *)*param_1, uVar2 = 0, lVar1 != 0)) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(lVar1);
      uVar2 = 0;
      if (lVar1 != 0) {
        (*ram0x0018a408)(param_1,lVar1,&local_10);
        uVar2 = local_10;
      }
    }
    return uVar2;
  }
  return 0;
}

