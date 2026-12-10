/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1297ee
 * address:    0x1297ee
 * size:       46 bytes, 16 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1297ee @ 001297ee
// undefined sub_1297ee()


void sub_1297ee(long *param_1)

{
  int iVar1;
  
  while( true ) {
    iVar1 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._7_8_)
                      (*(undefined1 *)(*param_1 + param_1[1]));
    if ((iVar1 == 0) || ((ulong)param_1[2] <= param_1[1] + 1U)) break;
    param_1[1] = param_1[1] + 1U;
  }
  return;
}

