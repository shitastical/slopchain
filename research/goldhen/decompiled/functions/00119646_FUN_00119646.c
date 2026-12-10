// FUN_00119646 @ 00119646
// undefined FUN_00119646()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00119646(undefined8 param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  code *pcVar4;
  long *plVar5;
  undefined8 *puVar6;
  long lVar7;
  
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._21_8_ = FUN_0011bfa7();
  FUN_0011b292(DAT_0018aa65);
  FUN_0011908c(param_1);
  FUN_00125bb0();
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1d] = '\0';
  uVar2 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_LayerManager_00185578);
  uVar3 = FUN_0011e5a2(&DAT_0018559f);
  plVar5 = (long *)0x0;
  pcVar4 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar2,s_FindContainerSceneByPath_001855a4,1);
  if (pcVar4 != (code *)0x0) {
    plVar5 = (long *)(*pcVar4)(uVar3);
  }
  puVar6 = (undefined8 *)FUN_0011c085(0x18);
  FUN_001288ac(puVar6);
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_ = puVar6;
  if (((plVar5 != (long *)0x0) && ((long *)*plVar5 != (long *)0x0)) &&
     (lVar7 = *(long *)*plVar5, lVar7 != 0)) {
    lVar7 = (*ram0x0018a4a0)(lVar7,s_RootWidget_001855bd);
    if (lVar7 != 0) {
      lVar7 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar7);
      if (lVar7 != 0) {
        pcVar4 = (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                                   (DAT_0018a9d0,lVar7);
        if (pcVar4 != (code *)0x0) {
          uVar2 = (*pcVar4)(plVar5);
          goto LAB_00119745;
        }
      }
    }
  }
  uVar2 = 0;
LAB_00119745:
  uVar1 = DAT_0018a9b0;
  uVar3 = DAT_0018a958;
  *puVar6 = uVar2;
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._45_8_ =
       FUN_0011e562(uVar1,uVar3,s_m_baseWidget_00188844 + 6);
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._37_8_ =
       FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_TitleIdLabel_0018540d + 7);
  if (DAT_0018aa65 != '\0') {
    FUN_00119206(&DAT_00185518);
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[9] = '\x01';
  }
  if (DAT_0018aa67 != '\0') {
    FUN_00119206(s_VRAM_USAGE_0018551c + 1);
    FUN_00119206(s_VRAM_USAGE_0018551c);
    FUN_00119206(s_CPU_USAGE_00185527);
    FUN_00119206(s_CPU_USAGE_AVG_00185531);
    FUN_00119206(s_CPU_TEMP_0018553f);
    FUN_00119206(s_SOC_TEMP_00185548);
    FUN_00119206(s_THREAD_COUNT_00185551);
    FUN_00119206(s_IP_ADDRESS_0018555e);
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] = '\x01';
  }
  FUN_00119140();
  FUN_001190fe();
  FUN_0011958c();
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[0x1e] = '\x01';
  return;
}

