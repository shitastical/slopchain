/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sce_vsh_shell_settings_126e42
 * address:    0x126e42
 * size:       169 bytes, 47 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('BottomLabelElementData' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.Settings.Core | BottomLabelElementData
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sce_vsh_shell_settings_126e42 @ 00126e42
// undefined shellui_sce_vsh_shell_settings_126e42()


undefined1  [16] shellui_sce_vsh_shell_settings_126e42(undefined8 param_1,undefined8 param_2)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_BottomLabelElementData_00188b7a);
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_MessageElementData_00188ba9 + 7);
  auVar3._0_8_ = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(auVar3._0_8_);
  uVar1 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar2,auVar3._0_8_,s_Show_TitleId_00187d64 + 10,uVar1);
  uVar1 = overlay_sub_11e5a2(param_2);
  shellui_sub_1381ec(uVar2,auVar3._0_8_,s_SecondTitle_00188771 + 6,uVar1);
  auVar3._8_8_ = in_RAX;
  return auVar3;
}

