/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128b78
 * address:    0x128b78
 * size:       15 bytes, 7 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128b78 @ 00128b78
// undefined sub_128b78()


uint sub_128b78(ulong param_1,undefined8 param_2,undefined4 param_3)

{
  return (int)CONCAT71((int7)((param_1 & 0xffffffff) >> 8),(byte)(param_1 & 0xffffffff) >> 7) *
         CONCAT31((int3)((uint)param_3 >> 8),0x1b) ^ (int)param_1 * 2;
}

