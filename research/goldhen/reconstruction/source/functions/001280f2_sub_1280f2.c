/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1280f2
 * address:    0x1280f2
 * size:       30 bytes, 11 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1280f2 @ 001280f2
// undefined sub_1280f2()


uint sub_1280f2(byte param_1,byte param_2)

{
  return (uint)param_1 << (8 - param_2 & 0x1f) | (int)(uint)param_1 >> (param_2 & 0x1f);
}

