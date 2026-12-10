/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11eba0
 * address:    0x11eba0
 * size:       18 bytes, 6 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11eba0 @ 0011eba0
// undefined sub_11eba0()


undefined8 sub_11eba0(long param_1)

{
  undefined8 uVar1;
  
  if (param_1 != 0) {
                    /* WARNING: Could not recover jumptable at 0x0011eba9. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._23_8_)();
    return uVar1;
  }
  return 0;
}

