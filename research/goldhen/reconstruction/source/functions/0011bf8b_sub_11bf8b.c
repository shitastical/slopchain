/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11bf8b
 * address:    0x11bf8b
 * size:       28 bytes, 8 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11bf8b @ 0011bf8b
// undefined sub_11bf8b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_11bf8b(long param_1)

{
  (*ram0x0018a690)(*(undefined8 *)(param_1 + 8));
                    /* WARNING: Could not recover jumptable at 0x0011bfa1. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a690)(param_1);
  return;
}

