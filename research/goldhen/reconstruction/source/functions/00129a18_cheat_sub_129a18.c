/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_129a18
 * address:    0x129a18
 * size:       47 bytes, 17 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_129a18 @ 00129a18
// undefined cheat_sub_129a18()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void cheat_sub_129a18(undefined8 *param_1,char param_2)

{
  sub_12999e(param_1[2]);
  if (param_2 != '\0') {
    (*ram0x0018a690)(*param_1);
  }
                    /* WARNING: Could not recover jumptable at 0x00129a41. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a690)(param_1);
  return;
}

