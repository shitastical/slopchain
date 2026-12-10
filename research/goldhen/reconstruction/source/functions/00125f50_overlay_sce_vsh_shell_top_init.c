/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sce_vsh_shell_top_init
 * address:    0x125f50
 * size:       555 bytes, 120 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('SystemAreaIconPSPlus' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.TopMenu | SystemAreaIconPSPlus | GetGlowPath
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sce_vsh_shell_top_init @ 00125f50
// undefined overlay_sce_vsh_shell_top_init()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_sce_vsh_shell_top_init(void)

{
  undefined8 uVar1;
  
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d80 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaIconPSPlus_0018889e
               ,s_GetGlowPath_00188892,0,&LAB_00125bd4);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d78 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaPluginBase_001888c6
               ,s_createOfflinePanel_001888b3,1,&LAB_00125bdc);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d70 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaIconPSPlus_0018889e
               ,s_LaunchPlugin_001888db,0,&LAB_00125be8);
  uVar1 = sub_11c085(0x40);
  sub_118ef4(uVar1,1);
  _DAT_001e4d68 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_SystemAreaIconPSPlus_0018889e
               ,s_InitIcon_001888e8,0,&LAB_0012617c);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d60 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_LiveAreaConfig_001888fd,
               s_InitDefault_001888f1,1,&LAB_00125bfa);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d58 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_TopMenuPlugin_001887fe,
               s_setImage_0018890c,6,&LAB_00125c00);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d50 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,s_LiveAreaConfig_001888fd,
               s_InitProperty_00188915,5);
  overlay_sce_vsh_shell_top_125e10();
  return;
}

