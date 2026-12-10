/*
 * GoldHEN 2.4b18.14 reconstruction -- option_menu_factory_sce_ctor
 * address:    0x12483c
 * size:       449 bytes, 123 instructions, 25 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('IsAppRunning' is referenced only from this function)
 * evidence:   OptionMenuFactory | Sce.Vsh.ShellUI.Library | IsAppRunning
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// option_menu_factory_sce_ctor @ 0012483c
// undefined option_menu_factory_sce_ctor()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 option_menu_factory_sce_ctor(long *param_1)

{
  char cVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *pcVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  long lVar7;
  
  uVar2 = overlay_sub_11e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Library_001854b3,s_OptionMenuFactory_00188226)
  ;
  uVar3 = overlay_sub_138095(param_1,s_Show_TitleId_00187d64 + 5);
  if ((DAT_0018aa81 != '\0') && (cVar1 = sub_123136(uVar3), cVar1 != '\0')) {
    pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar2,s_IsAppRunning_0018860b,1);
    if (pcVar4 != (code *)0x0) {
      if (param_1 == (long *)0x0) {
        cVar1 = (*pcVar4)(uVar3);
      }
      else {
        cVar1 = (*pcVar4)(param_1,uVar3);
      }
      if (cVar1 != '\0') goto LAB_0012494b;
    }
    DAT_0018aab0 = uVar3;
    uVar5 = overlay_sub_11e5a2(s_pssettings_play_mode_settings_fu_00188618);
    uVar6 = overlay_sub_11e5a2(&DAT_00188652);
    pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9c0,uVar2,s_BootAndAdd_00187032 + 7,5);
    if (pcVar4 != (code *)0x0) {
      if (param_1 == (long *)0x0) {
        (*pcVar4)(uVar6,0,0,uVar3);
      }
      else {
        (*pcVar4)(param_1,uVar6,0,0,uVar3,uVar5);
      }
    }
  }
LAB_0012494b:
  uVar3 = (**(code **)(DAT_0018ab60 + 8))(param_1);
  if (((((param_1 == (long *)0x0) || ((long *)*param_1 == (long *)0x0)) ||
       (lVar7 = *(long *)*param_1, lVar7 == 0)) ||
      ((lVar7 = (*ram0x0018a4a0)(lVar7,s_IsDevKitOrTestKitDevice_0018866d), lVar7 == 0 ||
       (lVar7 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar7), lVar7 == 0))))
     || (pcVar4 = (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                                    (DAT_0018a9d0,lVar7), pcVar4 == (code *)0x0)) {
    cVar1 = '\0';
  }
  else {
    cVar1 = (*pcVar4)(param_1);
  }
  if ((DAT_0018aaa5 == '\x01') && (cVar1 == '\0')) {
    overlay_sub_138f8a(DAT_0018a9c0,uVar2,param_1,s_AddDebugDelete_00188685);
    overlay_sub_138f8a(DAT_0018a9c0,uVar2,param_1,s_AddDebugSavedataManagement_00188694);
  }
  return uVar3;
}

