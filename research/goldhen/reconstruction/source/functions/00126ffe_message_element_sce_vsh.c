/*
 * GoldHEN 2.4b18.14 reconstruction -- message_element_sce_vsh
 * address:    0x126ffe
 * size:       141 bytes, 41 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('MessageElementData' is referenced only from this function)
 * evidence:   MessageElementData | Sce.Vsh.ShellUI.Settings.Core
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// message_element_sce_vsh @ 00126ffe
// undefined message_element_sce_vsh()


undefined1  [16] message_element_sce_vsh(undefined8 param_1,undefined8 param_2)

{
  undefined8 in_RAX;
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_MessageElementData_00188ba9);
  auVar3._0_8_ = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(auVar3._0_8_);
  uVar2 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar1,auVar3._0_8_,s_Show_TitleId_00187d64 + 10,uVar2);
  uVar2 = overlay_sub_11e5a2(param_2);
  shellui_sub_1381ec(uVar1,auVar3._0_8_,s_SecondTitle_00188771 + 6,uVar2);
  auVar3._8_8_ = in_RAX;
  return auVar3;
}

