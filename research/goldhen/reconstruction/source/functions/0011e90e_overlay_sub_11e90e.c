/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_11e90e
 * address:    0x11e90e
 * size:       62 bytes, 23 instructions, 6 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_11e90e @ 0011e90e
// undefined overlay_sub_11e90e()


long overlay_sub_11e90e(undefined8 param_1,int param_2)

{
  long lVar1;
  
  while( true ) {
    if (param_2 < 1) {
      return 0;
    }
    lVar1 = overlay_sub_11e84e(param_1,s_Instance_0018703d);
    if (lVar1 != 0) break;
    param_2 = param_2 + -1;
    (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._54_8_)(500);
  }
  return lVar1;
}

