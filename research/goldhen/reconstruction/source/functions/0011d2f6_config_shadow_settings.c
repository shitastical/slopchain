/*
 * GoldHEN 2.4b18.14 reconstruction -- config_shadow_settings
 * address:    0x11d2f6
 * size:       125 bytes, 27 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('TextShadowSettings' is referenced only from this function)
 * evidence:   TextShadowSettings
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_shadow_settings @ 0011d2f6
// undefined config_shadow_settings()


undefined8 config_shadow_settings(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_TextShadowSettings_00186685);
  uVar1 = shellui_sub_11e56c(uVar1);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar1);
  uVar2 = uicolor_ctor_126546(param_1,param_2,param_3);
  overlay_sub_138305(uVar1,s_UIColor_00188a22 + 2,uVar2);
  return uVar1;
}

