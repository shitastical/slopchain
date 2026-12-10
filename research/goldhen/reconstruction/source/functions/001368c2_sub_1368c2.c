/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1368c2
 * address:    0x1368c2
 * size:       76 bytes, 24 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1368c2 @ 001368c2
// undefined sub_1368c2()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1368c2(long param_1)

{
  if (param_1 != 0) {
    if (*(int *)(param_1 + 0x14) == 2) {
      sub_133c98();
    }
    if (*(int *)(param_1 + 0x14) - 2U < 2) {
      zn4_mono6_invoke_ip10_12d54a(param_1);
      sub_133f6c(param_1);
    }
    if (*(int *)(param_1 + 0x14) == 1) {
      sub_1309f9(param_1);
    }
                    /* WARNING: Could not recover jumptable at 0x00136907. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*ram0x0018a690)(param_1);
    return;
  }
  return;
}

