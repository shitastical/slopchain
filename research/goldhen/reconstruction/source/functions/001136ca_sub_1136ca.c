/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1136ca
 * address:    0x1136ca
 * size:       86 bytes, 21 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1136ca @ 001136ca
// undefined sub_1136ca()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1136ca(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5)

{
  ushort uVar1;
  
  uVar1 = install_sub_113620();
  if ((uVar1 & 0xfffd) == 0x1f9) {
                    /* WARNING: Could not recover jumptable at 0x0011370d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*_DAT_0019c8c0)();
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x0011371a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_0019c8b8)(param_1,param_2,param_3,param_4,param_5);
  return;
}

