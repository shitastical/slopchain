/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_1385c9
 * address:    0x1385c9
 * size:       40 bytes, 14 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_1385c9 @ 001385c9
// undefined overlay_sub_1385c9()


void overlay_sub_1385c9(long *param_1,undefined8 param_2)

{
  long lVar1;
  
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    sub_13855f(lVar1,param_1,param_2);
    return;
  }
  return;
}

