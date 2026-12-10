// FUN_00124df8 @ 00124df8
// undefined FUN_00124df8()


void FUN_00124df8(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  long lVar5;
  undefined8 uVar6;
  long lVar7;
  undefined8 uVar8;
  code *pcVar9;
  long lVar10;
  char *pcVar11;
  undefined4 *puVar12;
  byte bVar13;
  undefined4 auStack_5a8 [342];
  undefined8 uStack_50;
  undefined8 local_48;
  undefined8 local_40;
  
  bVar13 = 0;
  uStack_50 = 0x124e25;
  local_48 = param_1;
  local_40 = param_2;
  iVar2 = FUN_001383dc(param_3,s_KeyType_001886df);
  uStack_50 = 0x124e3d;
  iVar3 = FUN_001383dc(param_3,s_KeyEventType_001886e7);
  uStack_50 = 0x124e50;
  lVar5 = FUN_001380ed(local_48,s_Current_001886f4);
  uVar8 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
  uStack_50 = 0x124e65;
  uVar6 = FUN_00138095(lVar5,s_Show_TitleId_00187d64 + 10);
  uStack_50 = 0x124e6b;
  lVar7 = (*(code *)uVar8)(uVar6);
  if (lVar7 == 0) goto LAB_00125098;
  uStack_50 = 0x124e87;
  iVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (lVar7,s_id_goldhen_cheat_menu_001885ae);
  if ((iVar4 == 0) && (DAT_0018aad8 == '\0')) {
    if (iVar3 == 0) {
      if (iVar2 == 0xb) {
        uStack_50 = 0x124ed1;
        cVar1 = FUN_001157ee();
      }
      else {
        if (iVar2 != 0xc) goto LAB_00125098;
        uStack_50 = 0x124eca;
        cVar1 = FUN_00115842();
      }
      if (cVar1 != '\0') {
        DAT_0018aad8 = 1;
        pcVar11 = s__text__ZN10LinkedListI11CheatOff_00189d46 + 2;
        puVar12 = auStack_5a8;
        for (lVar10 = 0x158; lVar10 != 0; lVar10 = lVar10 + -1) {
          *puVar12 = *(undefined4 *)pcVar11;
          pcVar11 = pcVar11 + ((ulong)bVar13 * -2 + 1) * 4;
          puVar12 = puVar12 + (ulong)bVar13 * -2 + 1;
        }
        FUN_00115998();
        pcVar11 = s__text__ZN10LinkedListI11CheatOff_00189d46 + 2;
        puVar12 = auStack_5a8;
        for (lVar10 = 0x158; lVar10 != 0; lVar10 = lVar10 + -1) {
          *puVar12 = *(undefined4 *)pcVar11;
          pcVar11 = pcVar11 + ((ulong)bVar13 * -2 + 1) * 4;
          puVar12 = puVar12 + (ulong)bVar13 * -2 + 1;
        }
        FUN_001175aa(lVar5);
        DAT_0018aad8 = '\0';
      }
    }
    goto LAB_00125098;
  }
  uStack_50 = 0x124eae;
  iVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (lVar7,s_id_goldhen_utils_payloader_launc_00188589);
  if (iVar4 == 0) {
    if ((iVar3 != 0) || (iVar2 != 7)) goto LAB_00125098;
    uStack_50 = 0x124f55;
    uVar8 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                         s_SettingList_001876ad);
    uStack_50 = 0x124f6e;
    lVar5 = FUN_00138f8a(DAT_0018a9c0,uVar8,lVar5,s_GetFocusedItem_001876d7);
    uVar8 = s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_;
    if (lVar5 == 0) goto LAB_00125098;
    uStack_50 = 0x124f89;
    uVar6 = FUN_00138095(lVar5,s_Show_TitleId_00187d64 + 10);
    uStack_50 = 0x124f8e;
    uVar8 = (*(code *)uVar8)(uVar6);
    uStack_50 = 0x124f99;
    FUN_0011fc0a(uVar8);
  }
  else {
    uStack_50 = 0x124fb1;
    iVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (lVar7,s_id_goldhen_utils_payloader_autor_00188548);
    if (iVar4 != 0 || iVar3 != 0) goto LAB_00125098;
    if (iVar2 != 7) {
      uVar8 = 1;
      if (iVar2 != 0xb) {
        if (iVar2 != 0xc) goto LAB_00125098;
        uVar8 = 0;
      }
      uStack_50 = 0x125098;
      FUN_0012014e(lVar5,uVar8);
      goto LAB_00125098;
    }
    uStack_50 = 0x124fdd;
    uVar8 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_Settings_Core_001876b9,
                         s_SettingList_001876ad);
    uStack_50 = 0x124ff6;
    lVar10 = FUN_00138f8a(DAT_0018a9c0,uVar8,lVar5,s_GetFocusedItem_001876d7);
    if (lVar10 == 0) goto LAB_00125098;
    uStack_50 = 0x12500a;
    uVar8 = FUN_00138095(lVar10,s_Show_TitleId_00187d64 + 10);
    uStack_50 = 0x125013;
    uVar8 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar8);
    uStack_50 = 0x12501e;
    FUN_0011f7c8(uVar8);
    uStack_50 = 0x125026;
    lVar10 = FUN_00126694(uVar8);
    if (lVar10 != 0) {
      uStack_50 = 0x125033;
      FUN_00127352(uVar8);
    }
    uStack_50 = 0x12503b;
    uVar6 = FUN_0011eba0(lVar5);
    uStack_50 = 0x125053;
    pcVar9 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar6,s_CountItems_001886fc,0);
    if (pcVar9 != (code *)0x0) {
      if (lVar5 == 0) {
        uStack_50 = 0x125070;
        iVar2 = (*pcVar9)();
      }
      else {
        uStack_50 = 0x12506c;
        iVar2 = (*pcVar9)(lVar5);
      }
      if (iVar2 != 0) goto LAB_00125077;
    }
    uStack_50 = 0x125060;
    FUN_0011ffaa(lVar5);
  }
LAB_00125077:
  uStack_50 = 0x12507d;
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(uVar8);
LAB_00125098:
  uStack_50 = 0x1250a1;
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar7);
  FUN_00122f14(*(undefined8 *)(DAT_0018ab08 + 8),local_48,local_40,param_3);
  return;
}

