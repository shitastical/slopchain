/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129229
 * address:    0x129229
 * size:       43 bytes, 14 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129229 @ 00129229
// undefined sub_129229()


char * sub_129229(char *param_1)

{
  char cVar1;
  undefined *puVar2;
  undefined *extraout_RDX;
  
  puVar2 = &DAT_00188e55;
  while( true ) {
    if (*param_1 == '\0') {
      return (char *)0x0;
    }
    cVar1 = sub_1291d2((int)*param_1,puVar2);
    if (cVar1 == '\0') break;
    param_1 = param_1 + 1;
    puVar2 = extraout_RDX;
  }
  return param_1;
}

