/*
 * GoldHEN 2.4b18.14 reconstruction -- console_info_page_sce
 * address:    0x123510
 * size:       2409 bytes, 467 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ConsoleInfoPage' is referenced only from this function)
 * evidence:   ConsoleInfoPage | Sce.Vsh.ShellUI.Settings.ConsoleSettings | CheckRunningOnMainThread
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// console_info_page_sce @ 00123510
// undefined console_info_page_sce()


void console_info_page_sce(void)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined8 extraout_RDX;
  
  uVar2 = sub_11c085(0x18);
  sub_11f5f0(uVar2);
  pcVar3 = s_Diagnostics_0018826f;
  DAT_0018aab8 = uVar2;
  sub_11f562(uVar2,DAT_0018a9c8,s_Sce_PlayStation_Core_Runtime_0018827b,s_Diagnostics_0018826f,
               s_CheckRunningOnMainThread_00188256,0,0,&DAT_00188298,1,extraout_RDX);
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018aba0 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab98 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab90 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab88 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab80 = uVar2;
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._5_8_)();
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,iVar1 != 0);
  DAT_0018ab78 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab70 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab68 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018ab60 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab58 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab50 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab48 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab40 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab38 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018ab30 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab28 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab20 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018ab18 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018ab10 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018ab08 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018ab00 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018aaf8 = uVar2;
  uVar2 = sub_11c085(0x40);
  sub_118ef4(uVar2,1);
  DAT_0018aaf0 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018aae8 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018aae0 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018aad0 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018aac8 = uVar2;
  uVar2 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar2);
  DAT_0018aac0 = uVar2;
  overlay_sub_118dec(DAT_0018aba0,DAT_0018a9a0,s_System_Reflection_001882bd,s_Assembly_001882b4,
               s_GetManifestResourceStream_0018829a,1,&LAB_00122f22,pcVar3);
  overlay_sub_118dec(DAT_0018ab98,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Setting_001882ef,
               s_SettingsRootHandler_001882db,s_OnPreCreate_001882cf,2,sysinfo_goldhen_cheat_menu_combo_patches);
  overlay_sub_118dec(DAT_0018ab90,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Setting_001882ef,
               s_SettingsRootHandler_001882db,s_OnPageActivating_00188315,2,&LAB_00124578);
  overlay_sub_118dec(DAT_0018ab88,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Console_00188336,
               s_ConsoleInfoPage_00188326,s_OnPageActivating_00188315,2,&LAB_0012431e);
  overlay_sub_118dec(DAT_0018ab80,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Console_00188336,
               s_ConsoleInfoPage_00188326,s_OnPreCreate_001882cf,2,&LAB_001254b6);
  overlay_sub_118dec(DAT_0018ab78,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Setting_001882ef,
               s_SettingsRootHandler_001882db,s_OnPress_0018835f,2,zn4_mono6_invoke_jeeet);
  overlay_sub_118dec(DAT_0018ab70,DAT_0018a9c0,s_Sce_Vsh_ShellUI_WebBrowser_0018837e,s_AboutUtil_00188374,
               s_GetAboutHtml_00188367,1,sub_122cf4);
  overlay_sub_118dec(DAT_0018ab68,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Library_001854b3,
               s_OptionMenuFactory_00188226,s_AddQuitApplication_00188399,1,cheat_pssettings_play_settings_goldhen);
  overlay_sub_118dec(DAT_0018ab60,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Library_001854b3,
               s_OptionMenuFactory_00188226,s_Build_001883ac,0,option_menu_factory_sce_ctor);
  overlay_sub_118dec(DAT_0018ab58,DAT_0018a9c0,s_Sce_Vsh_ShellUI_PadInternal_001883c4,s_PadInfo_001883bc,
               s_PostEvent_001883b2,4,&LAB_00122fd8);
  overlay_sub_118dec(DAT_0018ab50,DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
               s_ApplicationMonitor_001883ef,s_OnAppLaunchEnd_001883e0,2,&DAT_00124bde);
  overlay_sub_118dec(DAT_0018ab48,DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
               s_ApplicationMonitor_001883ef,s_OnAppKillEnd_00188402,2,&LAB_00124c68);
  overlay_sub_118dec(DAT_0018ab40,DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
               s_ApplicationMonitor_001883ef,s_OnAppResumed_0018840f,2,&LAB_00124d0a);
  overlay_sub_118dec(DAT_0018ab38,DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,
               s_ApplicationMonitor_001883ef,s_OnAppSuspending_0018841c,2,&LAB_00124d7e);
  overlay_sub_118dec(DAT_0018ab30,DAT_0018a9c0,s_Sce_Vsh_ShellUI_00188452,s_SettingsApplication_0018843e,
               s_StartSettingsPage_0018842c,0,config_settings_sce_vsh_shell);
  overlay_sub_118dec(DAT_0018ab28,DAT_0018a9b0,DAT_0018a960,s_SettingsApplication_0018843e + 8,
               s_Update_00188462,0,&LAB_00123048);
  overlay_sub_118dec(DAT_0018ab20,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_PkgInst_001881a9,
               s_SearchJob_0018819f,s_SearchDir_001881de,2,&DAT_001234c8);
  overlay_sub_118dec(DAT_0018ab18,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_PkgInst_001881a9,
               s_SearchJob_0018819f,s_SearchUsb_00188469,0,&LAB_00123088);
  overlay_sub_118dec(DAT_0018ab10,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_PkgInst_001881a9,
               s_PageDefault_00188482,s_NewElementData_00188473,1,title_third);
  overlay_sub_118dec(DAT_0018ab08,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
               s_SettingPageStack_00188499,s_OnKeyEvent_0018848e,2,config_key_event_goldhen_cheat_load);
  overlay_sub_118dec(DAT_0018ab00,DAT_0018a9c0,s_Sce_Vsh_ShellUI_ContentInformati_001859a2,
               s_ContentInfo_001884b9,s_get_AppVersion_001884aa,0,&LAB_00122e2a);
  overlay_sub_118dec(DAT_0018aaf8,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_PkgInst_001881a9,
               s_PageDefault_00188482,s_OnPress_0018835f,2,&LAB_00124492);
  overlay_sub_118dec(DAT_0018aaf0,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_PkgInst_001881a9,
               s_PageDefault_00188482,s_SearchFinish_001884c5,1,&LAB_00122ece);
  overlay_sub_118dec(DAT_0018aae8,DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_BootHelper_00187027,
               &DAT_001884d2,4,plusdestination_pssettings_play_settings);
  overlay_sub_118dec(DAT_0018aae0,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
               s_SettingPage_001884e1,s_OnFocused_001884d7,1,&LAB_0012441c);
  sub_118dd0(DAT_0018aad0,s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._51_8_,&LAB_00122cbe);
  sub_118dd0(DAT_0018aac8,s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._35_8_,&LAB_00122cd0);
  sub_118dd0(DAT_0018aac0,s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._43_8_,&LAB_00122ce2);
  gold_hen_kef();
  sysinfo_goldhen_cracktro_support_toggle_patches();
  trophy_storage_native_call();
  overlay_sce_vsh_shell_top_init();
  cheat_gold_hen_update_cheats();
  DAT_0018aad9 = 1;
  return;
}

