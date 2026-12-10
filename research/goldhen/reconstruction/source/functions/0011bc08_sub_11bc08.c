/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11bc08
 * address:    0x11bc08
 * size:       34 bytes, 12 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11bc08 @ 0011bc08
// undefined sub_11bc08()


ulong sub_11bc08(char *param_1)

{
  char cVar1;
  ulong uVar2;
  
  uVar2 = 0x1505;
  if (param_1 != (char *)0x0) {
    while( true ) {
      cVar1 = *param_1;
      param_1 = param_1 + 1;
      if ((int)cVar1 == 0) break;
      uVar2 = uVar2 * 0x21 ^ (ulong)(uint)(int)cVar1;
    }
  }
  return uVar2;
}

