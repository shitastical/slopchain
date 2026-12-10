/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129be9
 * address:    0x129be9
 * size:       36 bytes, 11 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129be9 @ 00129be9
// undefined sub_129be9()


void sub_129be9(undefined8 *param_1,undefined8 param_2,ulong param_3)

{
  if (param_1 != (undefined8 *)0x0) {
    if ((ulong)param_1[1] < param_3) {
      param_3 = param_1[1];
    }
                    /* WARNING: Could not recover jumptable at 0x00129c06. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_2,*param_1,param_3);
    return;
  }
  return;
}

