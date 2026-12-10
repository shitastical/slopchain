/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sce_vsh_shell_settings_126d3a
 * address:    0x126d3a
 * size:       264 bytes, 74 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('LinkElementData' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.Settings.Core | LinkElementData | SecondTitle
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sce_vsh_shell_settings_126d3a @ 00126d3a
// undefined shellui_sce_vsh_shell_settings_126d3a()


undefined8
shellui_sce_vsh_shell_settings_126d3a(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined8 param_5)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_LinkElementData_00188b6a);
  uVar2 = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar2);
  uVar3 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar1,uVar2,s_Show_TitleId_00187d64 + 10,uVar3);
  uVar3 = overlay_sub_11e5a2(param_2);
  shellui_sub_1381ec(uVar1,uVar2,s_SecondTitle_00188771 + 6,uVar3);
  if (param_3 != 0) {
    uVar3 = overlay_sub_11e5a2(param_3);
    shellui_sub_1381ec(uVar1,uVar2,s_SecondTitle_00188771,uVar3);
  }
  uVar3 = overlay_sub_11e5a2(param_4);
  shellui_sub_1381ec(uVar1,uVar2,s_InitIcon_001888e8 + 4,uVar3);
  uVar3 = overlay_sub_11e5a2(param_5);
  shellui_sub_1381ec(uVar1,uVar2,s_DownloadFile_00188e31 + 8,uVar3);
  return uVar2;
}

