/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1001dd
 * address:    0x1001dd
 * size:       66 bytes, 14 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1001dd @ 001001dd
// undefined sub_1001dd()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1001dd(void)

{
  _DAT_0019c6c0 = *(undefined8 *)(_DAT_0019c780 + 0x6ed8);
  *(code **)(_DAT_0019c780 + 0x6ed8) = plugin_sce_sysmodule_preload_libkernel_load;
  return 0;
}

