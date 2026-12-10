// FUN_001181e2 @ 001181e2
// undefined FUN_001181e2()


void FUN_001181e2(long param_1)

{
  char cVar1;
  int iVar2;
  long lVar3;
  undefined8 uVar4;
  long lVar5;
  undefined8 uVar6;
  code *pcVar7;
  int iVar8;
  
  if (param_1 == 0) {
    return;
  }
  lVar3 = FUN_001380ed(param_1,s_ActiveItems_001852c9);
  iVar8 = 0;
  if (lVar3 != 0) {
    for (; iVar2 = FUN_001383dc(lVar3,s_MaxLineCount_00185469 + 7), iVar8 < iVar2; iVar8 = iVar8 + 1
        ) {
      uVar4 = FUN_0011e562(DAT_0018a9a0,s_System_Collections_ObjectModel_001852ea,
                           s_ReadOnlyCollection_1_001852d5);
      uVar4 = FUN_00138434(DAT_0018a9a0,uVar4,lVar3,s_get_Item_00185309,iVar8);
      uVar4 = FUN_001380ed(uVar4,s_ListVisualizer_00185312);
      uVar4 = FUN_0013850a(uVar4,s_m_decorator_00185321);
      lVar5 = FUN_0013850a(uVar4,s_m_iconImageBox_0018532d);
      if (lVar5 != 0) {
        uVar4 = FUN_0013850a(uVar4,s_m_decoratorParam_0018533c);
        uVar4 = FUN_0013850a(uVar4,s_AppBrowseItem_0018534d);
        uVar6 = FUN_00138095(uVar4,s_Show_TitleId_00187d64 + 5);
        cVar1 = FUN_00138251(uVar4,s_IsFolder_0018535b);
        if (cVar1 != '\0') {
          return;
        }
        uVar4 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
        uVar6 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar6);
        uVar6 = FUN_0011e5a2(s__s__s__s_00184fbd + 3,s_TitleIdPanel_00185364,uVar6);
        pcVar7 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar4,s_FindWidgetByName_00185371,1);
        if ((pcVar7 != (code *)0x0) && (lVar5 = (*pcVar7)(lVar5,uVar6), lVar5 != 0)) {
          uVar4 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
          pcVar7 = (code *)FUN_0011e7be(DAT_0018a9b0,uVar4,s_RemoveFromParent_00185382,0);
          if (pcVar7 != (code *)0x0) {
            (*pcVar7)(lVar5);
          }
        }
      }
    }
  }
  return;
}

