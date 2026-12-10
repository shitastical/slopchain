/*
 * GoldHEN 2.4b18.14 reconstruction -- install_sub_105d7a
 * address:    0x105d7a
 * size:       32 bytes, 9 instructions, 1 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   install
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_sub_105d7a @ 00105d7a
// undefined install_sub_105d7a()


void install_sub_105d7a(undefined1 *param_1,undefined8 param_2)

{
  *param_1 = 0xff;
  param_1[1] = 0x25;
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  *(undefined8 *)(param_1 + 6) = param_2;
  return;
}

