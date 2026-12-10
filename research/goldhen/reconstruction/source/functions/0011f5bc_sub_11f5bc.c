/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11f5bc
 * address:    0x11f5bc
 * size:       52 bytes, 15 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11f5bc @ 0011f5bc
// undefined sub_11f5bc()


void sub_11f5bc(undefined8 *param_1)

{
  if (param_1[1] != 0) {
    (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(*param_1,param_1[2],7);
                    /* WARNING: Could not recover jumptable at 0x0011f5e9. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(*param_1,param_1[1],param_1[2]);
    return;
  }
  return;
}

