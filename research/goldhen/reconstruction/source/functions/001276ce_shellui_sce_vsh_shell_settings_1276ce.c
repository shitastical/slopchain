/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sce_vsh_shell_settings_1276ce
 * address:    0x1276ce
 * size:       200 bytes, 55 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('TopLabelElementData' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.Settings.Core | TopLabelElementData | Margin
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sce_vsh_shell_settings_1276ce @ 001276ce
// undefined shellui_sce_vsh_shell_settings_1276ce()


undefined8 shellui_sce_vsh_shell_settings_1276ce(undefined8 param_1,undefined8 param_2,int param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_TopLabelElementData_00188c60);
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_MessageElementData_00188ba9 + 7);
  uVar1 = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar1);
  uVar3 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar2,uVar1,s_Show_TitleId_00187d64 + 10,uVar3);
  uVar3 = overlay_sub_11e5a2(param_2);
  shellui_sub_1381ec(uVar2,uVar1,s_SecondTitle_00188771 + 6,uVar3);
  if (-1 < param_3) {
    sub_13870b(uVar2,uVar1,s_Margin_00188c74,param_3);
  }
  return uVar1;
}

