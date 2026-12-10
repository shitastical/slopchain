/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129794
 * address:    0x129794
 * size:       65 bytes, 26 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129794 @ 00129794
// undefined sub_129794()


undefined8 sub_129794(long *param_1,long param_2)

{
  int iVar1;
  ulong uVar2;
  
  uVar2 = param_1[1];
  do {
    if ((ulong)param_1[2] <= uVar2) {
      return 0;
    }
    iVar1 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._7_8_)
                      (*(undefined1 *)(*param_1 + uVar2));
    if (iVar1 == 0) {
      if (param_2 == 0) {
        return CONCAT71((int7)((ulong)*param_1 >> 8),*(undefined1 *)(*param_1 + uVar2));
      }
      param_2 = 0;
    }
    uVar2 = uVar2 + 1;
  } while( true );
}

