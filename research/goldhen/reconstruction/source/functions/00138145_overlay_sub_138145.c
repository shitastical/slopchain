/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_138145
 * address:    0x138145
 * size:       91 bytes, 29 instructions, 7 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_138145 @ 00138145
// undefined overlay_sub_138145()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 overlay_sub_138145(long param_1)

{
  long lVar1;
  long lVar2;
  undefined8 local_20 [2];
  
  if (param_1 == 0) {
    return 0;
  }
  lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)();
  if ((lVar1 != 0) &&
     (lVar2 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._3_8_)(DAT_0018a9d0,param_1),
     lVar2 != 0)) {
    (*ram0x0018a3d0)(lVar2,lVar1,local_20);
    return local_20[0];
  }
  return 0;
}

