/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1291d2
 * address:    0x1291d2
 * size:       18 bytes, 9 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1291d2 @ 001291d2
// undefined sub_1291d2()


undefined1 sub_1291d2(char param_1,char *param_2)

{
  char cVar1;
  
  do {
    cVar1 = *param_2;
    if (cVar1 == '\0') {
      return 0;
    }
    param_2 = param_2 + 1;
  } while (cVar1 != param_1);
  return 1;
}

