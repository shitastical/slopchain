/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12d740
 * address:    0x12d740
 * size:       49 bytes, 17 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12d740 @ 0012d740
// undefined sub_12d740()


undefined8 sub_12d740(long param_1)

{
  if (param_1 != 0) {
    if (*(long *)(param_1 + 0x38) != 0) {
      (**(code **)(param_1 + 0x48))(*(undefined8 *)(param_1 + 0x50));
      *(undefined8 *)(param_1 + 0x38) = 0;
    }
    return 0;
  }
  return 0xfffffffe;
}

