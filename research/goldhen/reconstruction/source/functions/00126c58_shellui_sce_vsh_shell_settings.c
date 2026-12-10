/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sce_vsh_shell_settings
 * address:    0x126c58
 * size:       226 bytes, 67 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ButtonElementData' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.Settings.Core | ButtonElementData | SecondTitle
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sce_vsh_shell_settings @ 00126c58
// undefined shellui_sce_vsh_shell_settings()


undefined1  [16]
shellui_sce_vsh_shell_settings(undefined8 param_1,undefined8 param_2,long param_3,long param_4,undefined8 param_5)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_ButtonElementData_00188b58);
  auVar3._0_8_ = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(auVar3._0_8_);
  uVar2 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar1,auVar3._0_8_,s_Show_TitleId_00187d64 + 10,uVar2);
  uVar2 = overlay_sub_11e5a2(param_2);
  shellui_sub_1381ec(uVar1,auVar3._0_8_,s_SecondTitle_00188771 + 6,uVar2);
  if (param_3 != 0) {
    uVar2 = overlay_sub_11e5a2(param_3);
    shellui_sub_1381ec(uVar1,auVar3._0_8_,s_SecondTitle_00188771,uVar2);
  }
  if (param_4 != 0) {
    uVar2 = overlay_sub_11e5a2(param_4);
    shellui_sub_1381ec(uVar1,auVar3._0_8_,s_InitIcon_001888e8 + 4,uVar2);
  }
  auVar3._8_8_ = param_5;
  return auVar3;
}

