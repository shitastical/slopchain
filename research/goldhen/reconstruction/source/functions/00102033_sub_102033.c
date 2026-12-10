/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_102033
 * address:    0x102033
 * size:       16 bytes, 7 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_102033 @ 00102033
// undefined sub_102033()


undefined1  [16] sub_102033(undefined4 *param_1)

{
  undefined1 auVar1 [16];
  ulong in_RAX;
  
  sub_1038a4(*param_1);
  auVar1._8_8_ = 0;
  auVar1._0_8_ = in_RAX;
  return auVar1 << 0x40;
}

