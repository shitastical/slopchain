/*
 * GoldHEN 2.4b18.14 reconstruction -- machdep_upd
 * address:    0x12779d
 * size:       54 bytes, 12 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('machdep.upd_version' is referenced only from this function)
 * evidence:   machdep.upd_version
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// machdep_upd @ 0012779d
// undefined machdep_upd()


undefined4 machdep_upd(void)

{
  undefined4 local_14;
  undefined8 local_10 [2];
  
  local_10[0] = 4;
  (*DAT_0018a910)(s_machdep_upd_version_00188c7b,&local_14,local_10,0,0);
  return local_14;
}

