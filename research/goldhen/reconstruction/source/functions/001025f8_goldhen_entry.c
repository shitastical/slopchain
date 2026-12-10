/*
 * GoldHEN 2.4b18.14 reconstruction -- goldhen_entry
 * address:    0x1025f8
 * size:       140 bytes, 38 instructions, 1 blocks
 * confidence: high (verified-analysis)
 * name grade: proven -- verified by native analysis of the extracted table
 * evidence:   ELF e_entry; installs the patch sets and prints the version banner
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// entry @ 001025f8
// undefined goldhen_entry()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 processEntry goldhen_entry(void)

{
  sub_113c33();
  (*_DAT_0019c948)(s_GoldHEN_0019aca9,500);
  sub_105cc6();
  install_fake_pkg();
  install_fake_self();
  shellcore_sce_shell_core_patches();
  sub_10244e();
  exec_end();
  sub_113c51(s_GoldHEN_v2_4b18_14_loaded__Coded_0019acb1,0);
  sce_cloud_client_daemo_1032c4();
  sce_cloud_client_daemo();
  sce_cloud_client_daemo_10328f();
  shellui_sce_shell();
  sub_1001dd();
  (*_DAT_0019c990)(s__GoldHEN__All_done__0019acdc);
  return 0;
}

