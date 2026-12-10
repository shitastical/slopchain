/*
 * GoldHEN 2.4b18.14 reconstruction -- plusdestination_pssettings_play_settings
 * address:    0x122dc2
 * size:       103 bytes, 32 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('plusdestination:' is referenced only from this function)
 * evidence:   plusdestination: | pssettings:play?mode=settings&function=goldhen_menu
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// plusdestination_pssettings_play_settings @ 00122dc2
// undefined plusdestination_pssettings_play_settings()


void plusdestination_pssettings_play_settings(undefined8 param_1,undefined4 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6)

{
  undefined8 uVar1;
  long lVar2;
  
  uVar1 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)();
  lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._42_8_)
                    (uVar1,s_plusdestination__0018803d);
  if (lVar2 != 0) {
    param_1 = overlay_sub_11e5a2(s_pssettings_play_mode_settings_fu_0018804e);
  }
                    /* WARNING: Could not recover jumptable at 0x00122e27. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (**(code **)(DAT_0018aae8 + 8))(param_1,param_2,param_3,param_4,param_6);
  return;
}

