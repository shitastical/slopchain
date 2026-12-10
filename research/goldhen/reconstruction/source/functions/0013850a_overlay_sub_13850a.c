/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_13850a
 * address:    0x13850a
 * size:       42 bytes, 15 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_13850a @ 0013850a
// undefined overlay_sub_13850a()


undefined8 overlay_sub_13850a(long *param_1,undefined8 param_2)

{
  long lVar1;
  undefined8 uVar2;
  
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    uVar2 = sub_1384c3(lVar1,param_1,param_2);
    return uVar2;
  }
  return 0;
}

