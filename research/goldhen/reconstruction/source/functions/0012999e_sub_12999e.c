/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12999e
 * address:    0x12999e
 * size:       122 bytes, 40 instructions, 13 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12999e @ 0012999e
// undefined sub_12999e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_12999e(undefined8 *param_1)

{
  long *plVar1;
  
  if (param_1 != (undefined8 *)0x0) {
    sub_129788(*param_1);
    if (param_1[1] != 0) {
      sub_129788();
    }
    plVar1 = (long *)param_1[2];
    if (plVar1 != (long *)0x0) {
      for (; *plVar1 != 0; plVar1 = plVar1 + 1) {
        sub_1298cf();
      }
      (*ram0x0018a690)(param_1[2]);
    }
    plVar1 = (long *)param_1[3];
    if (plVar1 != (long *)0x0) {
      for (; *plVar1 != 0; plVar1 = plVar1 + 1) {
        sub_12999e();
      }
      (*ram0x0018a690)(param_1[3]);
    }
                    /* WARNING: Could not recover jumptable at 0x00129a11. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*ram0x0018a690)(param_1);
    return;
  }
  return;
}

