/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1280d4
 * address:    0x1280d4
 * size:       30 bytes, 11 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1280d4 @ 001280d4
// undefined sub_1280d4()


uint sub_1280d4(byte param_1,byte param_2)

{
  return (int)(uint)param_1 >> (8 - param_2 & 0x1f) | (uint)param_1 << (param_2 & 0x1f);
}

