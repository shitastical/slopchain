/*
 * GoldHEN 2.4b18.14 reconstruction -- install_sub_113604
 * address:    0x113604
 * size:       28 bytes, 8 instructions, 1 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   install
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_sub_113604 @ 00113604
// undefined install_sub_113604()


long install_sub_113604(void)

{
  long lVar1;
  
  lVar1 = rdmsr(0xc0000082);
  return lVar1 + -0x1c0;
}

