/*
 * GoldHEN 2.4b18.14 reconstruction -- gold_hen_cache0001_plugins
 * address:    0x121498
 * size:       100 bytes, 20 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/user/data/cache0001' is referenced only from this function)
 * evidence:   /user/data/GoldHEN | /user/data/cache0001 | /user/data/GoldHEN/plugins
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// gold_hen_cache0001_plugins @ 00121498
// undefined gold_hen_cache0001_plugins()


void gold_hen_cache0001_plugins(void)

{
  undefined8 in_RAX;
  
  mount_sub_127a03(s__user_data_GoldHEN_00184d53);
  mount_sub_127a03(s__user_data_cache0001_00187cb5);
  mount_sub_127a03(s__user_data_GoldHEN_plugins_00187b59);
  sub_127bea(s__user_data_cache0001_cache_dat_00187cca,s_DDS___0016d300,(long)DAT_001828f0);
  sub_127bea(s_file___user_data_profile_dat_00187873 + 6,&PNG_0016a154,(long)DAT_0016d2fc,in_RAX);
  return;
}

