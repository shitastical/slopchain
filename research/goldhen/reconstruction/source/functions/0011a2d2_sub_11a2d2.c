/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11a2d2
 * address:    0x11a2d2
 * size:       75 bytes, 20 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11a2d2 @ 0011a2d2
// undefined sub_11a2d2()


ulong sub_11a2d2(long *param_1)

{
  uint uVar1;
  long lVar2;
  ulong uVar3;
  
  uVar1 = DAT_001858cc;
  if (DAT_0018aa7c - 2U < 4) {
    uVar1 = *(uint *)(&DAT_00182da8 + (ulong)(DAT_0018aa7c - 2U) * 4);
  }
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar2 = *(long *)*param_1, lVar2 != 0)) {
    uVar3 = sub_13855f(lVar2,param_1,s_Scanlines_Opacity_00187ee5 + 10);
    return uVar3;
  }
  return (ulong)uVar1;
}

