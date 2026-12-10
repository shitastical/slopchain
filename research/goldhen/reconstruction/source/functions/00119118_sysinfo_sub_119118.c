/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_sub_119118
 * address:    0x119118
 * size:       40 bytes, 11 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   sysinfo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_sub_119118 @ 00119118
// undefined sysinfo_sub_119118()


float sysinfo_sub_119118(int *param_1,char param_2)

{
  float fVar1;
  
  fVar1 = 0.0;
  if (param_2 != '\0') {
    fVar1 = (float)*param_1 * DAT_001856cc + DAT_00189744;
    *param_1 = *param_1 + 1;
  }
  return fVar1;
}

