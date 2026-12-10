/*
 * GoldHEN 2.4b18.14 reconstruction -- recording_monitor_sce_vsh_handler
 * address:    0x11ab5e
 * size:       267 bytes, 61 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('RecordingMonitor' is referenced only from this function)
 * evidence:   RecordingMonitor | Sce.Vsh.ShellUI.Base | handlerSplashFinished
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// recording_monitor_sce_vsh_handler @ 0011ab5e
// undefined recording_monitor_sce_vsh_handler()


void recording_monitor_sce_vsh_handler(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  mount_sub_127a03(s_D_user_data_GoldHEN_stats_001858d7 + 1);
  uVar1 = sub_11c085(0x40);
  uVar2 = overlay_sub_118ea8(uVar1);
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318._64_8_ = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Base_00185956,s_RecordingMonitor_00185945,
               s_handlerSplashFinished_0018592f,2,&LAB_0011ac6a,uVar2);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318._56_8_ = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Base_00185956,s_RecordingMonitor_00185945,
               s_handlerAppFocusEnd_0018596b,2,&LAB_0011aa40);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318._48_8_ = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_ContentInformati_001859a2,
               s_ContentInfoScene_00185991,s_createContentItems_0018597e,0,info_list_panel_content);
  return;
}

