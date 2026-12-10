/*
 * GoldHEN 2.4b18.14 reconstruction -- custom_element_sce_vsh
 * address:    0x127646
 * size:       136 bytes, 40 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('UserCustomElementData' is referenced only from this function)
 * evidence:   UserCustomElementData | Sce.Vsh.ShellUI.Settings.Core
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// custom_element_sce_vsh @ 00127646
// undefined custom_element_sce_vsh()


undefined1  [16] custom_element_sce_vsh(undefined8 param_1,int param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  uVar1 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                       s_UserCustomElementData_00188c4a);
  auVar3._0_8_ = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(auVar3._0_8_);
  uVar2 = overlay_sub_11e5a2(param_1);
  shellui_sub_1381ec(uVar1,auVar3._0_8_,s_Show_TitleId_00187d64 + 10,uVar2);
  if (param_2 != 0) {
    sub_13870b(uVar1,auVar3._0_8_,s_GetTextHeight_00186698 + 7,param_2);
  }
  auVar3._8_8_ = param_4;
  return auVar3;
}

