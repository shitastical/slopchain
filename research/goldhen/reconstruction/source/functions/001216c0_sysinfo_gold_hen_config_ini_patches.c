/*
 * GoldHEN 2.4b18.14 reconstruction -- sysinfo_gold_hen_config_ini_patches
 * address:    0x1216c0
 * size:       2107 bytes, 465 instructions, 4 blocks
 * confidence: high (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN/config.ini | FTPServer | BinLoader
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sysinfo_gold_hen_config_ini_patches @ 001216c0
// undefined sysinfo_gold_hen_config_ini_patches()


undefined1 sysinfo_gold_hen_config_ini_patches(void)

{
  char cVar1;
  undefined8 uVar2;
  
  uVar2 = sub_117b89();
  cVar1 = zn4_mono6_invoke_ip10(uVar2,s__user_data_GoldHEN_config_ini_00187d1b);
  if (cVar1 == '\0') {
    sysinfo_sub_118046(uVar2,s_BinLoader_00187d39,s_FPS_Enabled_00187da1 + 4,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_FTPServer_00187d43,s_FPS_Enabled_00187da1 + 4,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_KLogServer_00187d59,s_TTYRedirect_00187d4d,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_Next_Cheat_001851e4 + 5,s_Show_TitleId_00187d64,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_Next_Cheat_001851e4 + 5,s_Menu_Enabled_00187d71,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_Next_Cheat_001851e4 + 5,s_Menu_Combo_00187d7e,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_Next_Cheat_001851e4 + 5,s_Menu_GameOption_Enabled_00187d89,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_Next_Cheat_001851e4 + 5,s_Game_Patch_Download_Source_00187f2c + 0xb,
                 &DAT_00187306);
    sysinfo_sub_118046(uVar2,s_Next_Cheat_001851e4 + 5,s_Game_Patch_Download_Selection_00187f47 + 0xb,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_FPS_Enabled_00187da1,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_FPS_Visible_00187db9,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_Enabled_00187dc5,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_RAM_Usage_Visible_00187dd6,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_VRAM_Usage_Visible_00187df1,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_CPU_Usage_Visible_00187e0d,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_CPU_Usage_AVG_Visible_00187e28,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_CPU_Temp_Visible_00187e47,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_SOC_Temp_Visible_00187e61,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_Thread_Count_Visible_00187e7b,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_SysInfos_IP_Address_Visible_00187e99,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_Labels_Position_00187eb5,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_Labels_Colour_00187ec5,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_Scanlines_Enabled_00187ed3,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameOverlay_00187dad,s_Scanlines_Opacity_00187ee5,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_PluginLoader_Enabled_00187ef7,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Enabled_00187f19,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Source_00187f2c,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Selection_00187f47,
                 s__user_data_cache0001_00187cb5 + 0x13);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_AIO_Fix_Enabled_00187f65,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Source_00187f2c + 0xb,
                 &DAT_00187306);
    sysinfo_sub_118046(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Selection_00187f47 + 0xb,
                 &DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3 + 4,s_FPS_Enabled_00187da1 + 4,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Game_Patch_Download_Source_00187f2c + 0x14
                 ,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Subdirectories_Enabled_00187f75,
                 &DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Info_Visible_00187f8c,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Path_Visible_00187f99,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Bgft_Enabled_00187fa6,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_GameDebugSettings_00187fb3,s_FPS_Enabled_00187da1 + 4,&DAT_00187306);
    sysinfo_sub_118046(uVar2,s_PPPoE_00187fc5,s_Game_Patch_Enabled_00187f19 + 5,&DAT_00187306);
    zn4_mono6_invoke_ip10_117f4c(uVar2,s__user_data_GoldHEN_config_ini_00187d1b);
  }
  else {
    sub_11815a(uVar2,s_BinLoader_00187d39,s_FPS_Enabled_00187da1 + 4,&DAT_0018aa48);
    sub_11815a(uVar2,s_FTPServer_00187d43,s_FPS_Enabled_00187da1 + 4,&DAT_0018aa49);
    sub_11815a(uVar2,s_KLogServer_00187d59,s_TTYRedirect_00187d4d,&DAT_0018aa4a);
    sub_118137(uVar2,s_Next_Cheat_001851e4 + 5,s_Show_TitleId_00187d64,&DAT_0018aa4c);
    sub_11815a(uVar2,s_Next_Cheat_001851e4 + 5,s_Menu_Enabled_00187d71,&DAT_0018aa50);
    sub_118137(uVar2,s_Next_Cheat_001851e4 + 5,s_Menu_Combo_00187d7e,&DAT_0018aa54);
    sub_11815a(uVar2,s_Next_Cheat_001851e4 + 5,s_Menu_GameOption_Enabled_00187d89,&DAT_0018aa58);
    sub_118137(uVar2,s_Next_Cheat_001851e4 + 5,s_Game_Patch_Download_Source_00187f2c + 0xb,
                 &DAT_0018aa5c);
    sub_118137(uVar2,s_Next_Cheat_001851e4 + 5,s_Game_Patch_Download_Selection_00187f47 + 0xb,
                 &DAT_0018aa60);
    sub_11815a(uVar2,s_Next_Cheat_001851e4 + 5,s_AutoApply_Enabled_00187fcb,&DAT_0018aa64);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_FPS_Enabled_00187da1,&DAT_0018aa65);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_FPS_Visible_00187db9,&DAT_0018aa66);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_Enabled_00187dc5,&DAT_0018aa67);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_RAM_Usage_Visible_00187dd6,&DAT_0018aa68);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_VRAM_Usage_Visible_00187df1,&DAT_0018aa69);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_CPU_Usage_Visible_00187e0d,&DAT_0018aa6a);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_CPU_Usage_AVG_Visible_00187e28,
                 &DAT_0018aa6b);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_CPU_Temp_Visible_00187e47,&DAT_0018aa6c);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_SOC_Temp_Visible_00187e61,&DAT_0018aa6d);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_Thread_Count_Visible_00187e7b,&DAT_0018aa6e
                );
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_SysInfos_IP_Address_Visible_00187e99,&DAT_0018aa6f);
    sub_118137(uVar2,s_GameOverlay_00187dad,s_Labels_Position_00187eb5,&DAT_0018aa70);
    sub_118137(uVar2,s_GameOverlay_00187dad,s_Labels_Colour_00187ec5,&DAT_0018aa74);
    sub_11815a(uVar2,s_GameOverlay_00187dad,s_Scanlines_Enabled_00187ed3,&DAT_0018aa78);
    sub_118137(uVar2,s_GameOverlay_00187dad,s_Scanlines_Opacity_00187ee5,&DAT_0018aa7c);
    sub_11815a(uVar2,s_PluginLoader_00187f0c,s_PluginLoader_Enabled_00187ef7,&DAT_0018aa80);
    sub_11815a(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Enabled_00187f19,&DAT_0018aa81);
    sub_118137(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Source_00187f2c,&DAT_0018aa84);
    sub_118137(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Selection_00187f47,
                 &DAT_0018aa88);
    sub_11815a(uVar2,s_PluginLoader_00187f0c,s_AIO_Fix_Enabled_00187f65,&DAT_0018aa8c);
    sub_118137(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Source_00187f2c + 0xb,
                 &DAT_0018aa90);
    sub_118137(uVar2,s_PluginLoader_00187f0c,s_Game_Patch_Download_Selection_00187f47 + 0xb,
                 &DAT_0018aa94);
    sub_118137(uVar2,s_GameDebugSettings_00187fb3 + 4,s_FPS_Enabled_00187da1 + 4,&DAT_0018aa98);
    sub_118137(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Pkg_Source_00187fdd,&DAT_0018aaa0);
    sub_11815a(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Subdirectories_Enabled_00187f75,
                 &DAT_0018aa9c);
    sub_11815a(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Info_Visible_00187f8c,&DAT_0018aa9d);
    sub_11815a(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Path_Visible_00187f99,&DAT_0018aa9e);
    sub_11815a(uVar2,s_GameDebugSettings_00187fb3 + 4,s_Bgft_Enabled_00187fa6,&DAT_0018aaa4);
    sub_11815a(uVar2,s_GameDebugSettings_00187fb3,s_FPS_Enabled_00187da1 + 4,&DAT_0018aaa5);
    sub_11815a(uVar2,s_PPPoE_00187fc5,s_Game_Patch_Enabled_00187f19 + 5,&DAT_0018aaa6);
    sub_11815a(uVar2,s_BDApp_00187ff9,s_AutoKill_Enabled_00187fe8,&DAT_0018aaa7);
    sub_11815a(uVar2,s_BDApp_00187ff9,s_AutoEject_Enabled_00187fff,&DAT_0018aaa8);
    sub_11815a(uVar2,s_Date_Time_00188025,s_Auto_Update_Enabled_00188011,&DAT_0018aaa9);
    sub_118137(uVar2,s_Date_Time_00188025,s_Update_Source_0018802f,&DAT_0018aaac);
  }
  sub_117bb9(uVar2);
  return 1;
}

