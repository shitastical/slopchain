/*
 * GoldHEN 2.4b18.14 reconstruction -- shellui_sce_vsh_shell_settings_126eec
 * address:    0x126eec
 * size:       274 bytes, 78 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ToggleSwitchElementData' is referenced only from this function)
 * evidence:   Sce.Vsh.ShellUI.Settings.Core | ToggleSwitchElementData | SecondTitle
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellui_sce_vsh_shell_settings_126eec @ 00126eec
// undefined shellui_sce_vsh_shell_settings_126eec()


undefined8
shellui_sce_vsh_shell_settings_126eec(undefined8 param_1,undefined8 param_2,long param_3,long param_4,long param_5)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_ToggleSwitchElementData_00188b91);
  uVar2 = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar2);
  uVar3 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar1,uVar2,s_Show_TitleId_00187d64 + 10,uVar3);
  uVar3 = overlay_sub_11e5a2(param_2);
  shellui_sub_1381ec(uVar1,uVar2,s_SecondTitle_00188771 + 6,uVar3);
  if (param_3 != 0) {
    uVar3 = sub_11e67e(param_3);
    shellui_sub_1381ec(uVar1,uVar2,s_SecondTitle_00188771,uVar3);
  }
  if (param_4 != 0) {
    uVar3 = sub_11e67e(param_4);
    shellui_sub_1381ec(uVar1,uVar2,s_Description_001850bd,uVar3);
  }
  if (param_5 != 0) {
    uVar3 = overlay_sub_11e5a2(param_5);
    shellui_sub_1381ec(uVar1,uVar2,s_InitIcon_001888e8 + 4,uVar3);
  }
  return uVar2;
}

