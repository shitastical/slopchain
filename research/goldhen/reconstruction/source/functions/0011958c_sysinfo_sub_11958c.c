/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_sub_11958c
 * address:    0x11958c
 * size:       97 bytes, 25 instructions, 1 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   sysinfo
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_sub_11958c @ 0011958c
// undefined sysinfo_sub_11958c()


void sysinfo_sub_11958c(void)

{
  undefined4 local_c;
  
  local_c = 0;
  sub_138c3a(&local_c);
  vram_usage(&local_c);
  cpu_usage(&local_c);
  cpu_usage_average_neo(&local_c);
  sysinfo_cpu(&local_c);
  sysinfo_soc(&local_c);
  zn4_mono12_set_property_thread(&local_c);
  address(&local_c);
  fps();
  return;
}

