/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105ed7
 * address:    0x105ed7
 * size:       29 bytes, 11 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105ed7 @ 00105ed7
// undefined sub_105ed7()


char * sub_105ed7(char *param_1,int param_2)

{
  char *pcVar1;
  
  pcVar1 = (char *)0x0;
  for (; *param_1 != '\0'; param_1 = param_1 + 1) {
    if (*param_1 == param_2) {
      pcVar1 = param_1;
    }
  }
  return pcVar1;
}

