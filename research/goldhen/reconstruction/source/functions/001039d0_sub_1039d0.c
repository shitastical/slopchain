/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1039d0
 * address:    0x1039d0
 * size:       31 bytes, 9 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1039d0 @ 001039d0
// undefined sub_1039d0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1039d0(int param_1)

{
  long *plVar1;
  
  plVar1 = (long *)*_DAT_0019c788;
  do {
    if ((int)plVar1[0x16] == param_1) {
      return;
    }
    plVar1 = (long *)*plVar1;
  } while (plVar1 != (long *)0x0);
  return;
}

