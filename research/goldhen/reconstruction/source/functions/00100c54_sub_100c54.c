/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100c54
 * address:    0x100c54
 * size:       88 bytes, 28 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100c54 @ 00100c54
// undefined sub_100c54()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_100c54(undefined8 param_1,undefined8 param_2,long param_3)

{
  int iVar1;
  undefined8 uVar2;
  long unaff_RBP;
  
  if (*(long *)(unaff_RBP + -8) != 0) {
    iVar1 = sub_100b26();
    if (iVar1 != 0) {
      *(undefined4 *)(param_3 + 4) = 0;
      return 0;
    }
  }
                    /* WARNING: Could not recover jumptable at 0x00100c95. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar2 = (*_DAT_0019c800)(param_1,param_2);
  return uVar2;
}

