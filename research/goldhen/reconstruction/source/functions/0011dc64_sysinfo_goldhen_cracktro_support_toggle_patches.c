/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_goldhen_cracktro_support_toggle_patches
 * address:    0x11dc64
 * size:       1711 bytes, 350 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('id_goldhen_cracktro' is referenced only from this function)
 * evidence:   id_goldhen_cracktro | id_about_me | id_support
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_goldhen_cracktro_support_toggle_patches @ 0011dc64
// undefined sysinfo_goldhen_cracktro_support_toggle_patches()


void sysinfo_goldhen_cracktro_support_toggle_patches(void)

{
  DAT_0018a948 = sysinfo_sub_11bfa7();
  sub_11dc18(s_id_goldhen_cracktro_00186b89,&LAB_0011d7a1,0,0);
  sub_11dc18(s_id_about_me_00186b9d,&LAB_0011d7b3,0,0);
  sub_11dc18(s_id_support_00186ba9,&LAB_0011d7c5,0,0);
  sub_11dbbd(s_id_goldhen_toggle_ftp_00186bb4,&DAT_0018aa49,1,&LAB_00121562,0,0);
  sub_11dbbd(s_id_goldhen_toggle_binloader_00186bca,&DAT_0018aa48,1,&LAB_001215de,0,0);
  sub_11dbbd(s_id_goldhen_toggle_klog_tty_redir_00186be6,&DAT_0018aa4a,1,&LAB_001215f4,0,0);
  sub_11dbbd(s_id_goldhen_toggle_pppoe_patch_00186c0a,&DAT_0018aaa6,1,&LAB_0012160c,0,0);
  sub_11dbbd(s_id_goldhen_toggle_bdapp_autokill_00186c28,&DAT_0018aaa7,1,goldhen_toggle_bdapp_autoeject,0,0);
  sub_11dbbd(s_id_goldhen_toggle_bdapp_autoejec_00186b67,&DAT_0018aaa8,1,sub_122ca8,0,0);
  sub_11dbbd(s_id_goldhen_toggle_cheat_menu_00186c49,&DAT_0018aa50,1,cheat_goldhen_menu_combo,0,0);
  sub_11db62(s_id_goldhen_cheat_menu_combo_00186b06,&DAT_0018aa54,2,sub_122ca8,0,0);
  sub_11dbbd(s_id_goldhen_toggle_cheat_menu_gam_00186b22,&DAT_0018aa58,1,sub_122ca8,0,0);
  sub_11dbbd(s_id_goldhen_cheat_autoapply_00186b4c,&DAT_0018aa64,1,sub_122ca8,0,0);
  sub_11db62(s_id_goldhen_cheat_settings_titlei_00186c66,
               s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3 + 5,2,&LAB_00118ace,0,0);
  sub_11dbbd(s_id_goldhen_game_overlay_fps_enab_00186abe,&DAT_0018aa65,1,fps_goldhen_game_overlay,0,0);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_00186c88,&DAT_0018aa67,1,sysinfo_goldhen_game_overlay_sysinfos,0,0);
  sub_11dbbd(s_id_goldhen_plugin_settings_enabl_001868fc,&DAT_0018aa80,1,plugin_goldhen_settings_enabled,0,0);
  sub_11dbbd(s_id_goldhen_game_patch_plugin_set_001868ce,&DAT_0018aa81,1,plugin_goldhen_game_patch_patches,0,0);
  sub_11db07(s_id_goldhen_patch_download_00186cb1,0,5,&LAB_0011d7d7,0,0);
  sub_11db62(s_id_goldhen_patch_download_settin_00186ccb,&DAT_0018aa84,2,sub_122ca8);
  sub_11db62(s_id_goldhen_patch_download_settin_00186cf5,&DAT_0018aa88,2,sub_122ca8);
  sub_11dbbd(s_id_goldhen_aio_fix_plugin_settin_001868a3,&DAT_0018aa8c,1,plugin_goldhen_aio_fix);
  sub_11db62(s_id_goldhen_plugin_download_setti_00186d22,&DAT_0018aa90,2,sub_122ca8);
  sub_11db07(s_id_goldhen_plugin_download_00186d4d,0,5,&LAB_0011d7e0);
  sub_11db62(s_id_goldhen_debug_settings_source_00186d68,&DAT_0018aaa0,2,sub_122ca8);
  sub_11dbbd(s_id_goldhen_debug_settings_search_00186d89,&DAT_0018aa9c,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_debug_settings_info_v_00186db9,&DAT_0018aa9d,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_debug_settings_path_v_00186de0,&DAT_0018aa9e,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_debug_settings_bgft_e_00186e07,&DAT_0018aaa4,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_fps_visi_00186ae2,&DAT_0018aa66,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_0018691f,&DAT_0018aa68,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_00186952,&DAT_0018aa69,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_00186986,&DAT_0018aa6a,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_001869b9,&DAT_0018aa6b,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_001869f0,&DAT_0018aa6c,1,sub_122ca8);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_00186a22,&DAT_0018aa6d,1,sub_122ca8,0,0);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_00186a54,&DAT_0018aa6e,1,sub_122ca8,0,0);
  sub_11dbbd(s_id_goldhen_game_overlay_sysinfos_00186a8a,&DAT_0018aa6f,1,sub_122ca8,0,0);
  sub_11db62(s_id_goldhen_game_overlay_text_pos_00186e2e,&DAT_0018aa70,2,&LAB_0011d86d,0,0);
  sub_11db62(s_id_goldhen_game_overlay_text_col_00186e54,&DAT_0018aa74,2,&LAB_0011d834,0,0);
  sub_11dbbd(s_id_goldhen_game_overlay_scanline_00186e78,&DAT_0018aa78,1,sysinfo_goldhen_game_overlay_scanlines,0,0);
  sub_11db62(s_id_goldhen_game_overlay_scanline_00186879,&DAT_0018aa7c,2,&LAB_0011a31e,0,0);
  sub_11db62(s_id_goldhen_debug_settings_enable_00186ea2,&DAT_0018aa98,2,sub_122ca8,0,0);
  sub_11dbbd(s_id_goldhen_game_debug_settings_e_00186ec4,&DAT_0018aaa5,1,sub_122ca8,0,0);
  sub_11db62(s_id_goldhen_cheat_download_settin_00186eeb,&DAT_0018aa5c,2,sub_122ca8,0,0);
  sub_11db62(s_id_goldhen_cheat_download_settin_00186f15,&DAT_0018aa60,2,sub_122ca8,0,0);
  sub_11db07(s_id_goldhen_cheat_download_00186f42,0,5,&LAB_0011d7e9,0,0);
  sub_11db07(s_id_goldhen_datetime_update_00186f5c,0,5,&LAB_0011d7f2,0,0);
  sub_11dbbd(s_id_goldhen_datetime_autoupdate_00186f77,&DAT_0018aaa9,1,&LAB_0011d798,0,0);
  sub_11db62(s_id_goldhen_datetime_update_sourc_00186f96,&DAT_0018aaac,2,sub_122ca8,0,0);
  return;
}

