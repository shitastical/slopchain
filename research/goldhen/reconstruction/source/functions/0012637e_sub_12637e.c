/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12637e
 * address:    0x12637e
 * size:       92 bytes, 26 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12637e @ 0012637e
// undefined sub_12637e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_12637e(void)

{
  long lVar1;
  
  lVar1 = _DAT_001e4d98;
  if (_DAT_001e4d98 != 0) {
    sub_118f40(_DAT_001e4d98);
    sub_11c095(lVar1);
  }
  lVar1 = _DAT_001e4d90;
  if (_DAT_001e4d90 != 0) {
    sub_118f40(_DAT_001e4d90);
    sub_11c095(lVar1);
  }
  lVar1 = _DAT_001e4d88;
  if (_DAT_001e4d88 != 0) {
    sub_118f40(_DAT_001e4d88);
    sub_11c095(lVar1);
    return;
  }
  return;
}

