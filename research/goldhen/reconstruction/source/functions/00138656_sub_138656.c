/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_138656
 * address:    0x138656
 * size:       43 bytes, 15 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_138656 @ 00138656
// undefined sub_138656()


void sub_138656(long *param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar1 = *(long *)*param_1, lVar1 != 0)) {
    sub_1385f1(lVar1,param_1,param_2,param_3);
    return;
  }
  return;
}

