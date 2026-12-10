/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_138534
 * address:    0x138534
 * size:       43 bytes, 15 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_138534 @ 00138534
// undefined overlay_sub_138534()


void overlay_sub_138534(long *param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    shellui_sub_1381ec(lVar1,param_1,param_2,param_3);
    return;
  }
  return;
}

