/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sub_11e56c
 * address:    0x11e56c
 * size:       28 bytes, 8 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   shellui
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sub_11e56c @ 0011e56c
// undefined shellui_sub_11e56c()


undefined8 shellui_sub_11e56c(long param_1)

{
  undefined8 uVar1;
  
  if (param_1 != 0) {
                    /* WARNING: Could not recover jumptable at 0x0011e57f. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._19_8_)(DAT_0018a9d0,param_1);
    return uVar1;
  }
  return 0;
}

