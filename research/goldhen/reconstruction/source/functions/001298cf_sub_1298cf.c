/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1298cf
 * address:    0x1298cf
 * size:       31 bytes, 9 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1298cf @ 001298cf
// undefined sub_1298cf()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1298cf(undefined8 *param_1)

{
  sub_129788(*param_1);
  sub_129788(param_1[1]);
                    /* WARNING: Could not recover jumptable at 0x001298e8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a690)(param_1);
  return;
}

