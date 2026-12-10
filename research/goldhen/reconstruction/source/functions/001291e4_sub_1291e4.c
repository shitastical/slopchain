/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1291e4
 * address:    0x1291e4
 * size:       39 bytes, 14 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1291e4 @ 001291e4
// undefined sub_1291e4()


char * sub_1291e4(char *param_1)

{
  int iVar1;
  
  while( true ) {
    if (*param_1 == '\0') {
      return (char *)0x0;
    }
    iVar1 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._15_8_)();
    if (iVar1 == 0) break;
    param_1 = param_1 + 1;
  }
  return param_1;
}

