/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_sub_11a796
 * address:    0x11a796
 * size:       32 bytes, 9 instructions, 4 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   sysinfo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_sub_11a796 @ 0011a796
// undefined sysinfo_sub_11a796()


void sysinfo_sub_11a796(void)

{
  if (DAT_0018aa78 == '\0') {
    sysinfo_gold_hen_scanline_find();
  }
  else {
    sysinfo_gold_hen_scanline_find_11a718();
  }
  sysinfo_gold_hen_config_ini_patches_121f44();
  return;
}

