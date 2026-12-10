// FUN_00118452 @ 00118452
// undefined FUN_00118452()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00118452(long param_1)

{
  char cVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  long *plVar8;
  long lVar9;
  undefined4 uVar10;
  
  if ((param_1 == 0) || ((int)s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ < 1)) {
    return;
  }
  uVar2 = FUN_0013850a(param_1,s_m_iconImageBox_0018532d);
  uVar3 = FUN_0013850a(param_1,s_m_decoratorParam_0018533c);
  uVar3 = FUN_0013850a(uVar3,s_AppBrowseItem_0018534d);
  uVar4 = FUN_00138095(uVar3,s_Show_TitleId_00187d64 + 5);
  cVar1 = FUN_00138251(uVar3,s_IsFolder_0018535b);
  lVar5 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar4);
  if ((lVar5 == 0) || (cVar1 != '\0')) {
    return;
  }
  uVar10 = FUN_001382a9(uVar2,s_GetTextWidth_00185569 + 7);
  uVar3 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_SystemAreaPanel_00188834 + 10);
  uVar3 = FUN_0011e56c(uVar3);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar3);
  uVar6 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar4);
  uVar6 = FUN_0011e5a2(s__s__s__s_00184fbd + 3,s_TitleIdPanel_00185364,uVar6);
  FUN_00138534(uVar3,s_sceKernelGetThreadName_00185d27 + 0x12,uVar6);
  FUN_001385c9(uVar10,uVar3,s_GetTextWidth_00185569 + 7);
  FUN_001385c9(DAT_001854cc,uVar3,s_GetTextHeight_00186698 + 7);
  uVar6 = FUN_001264a2(0,0,0,DAT_001854d0);
  FUN_00138305(uVar3,s_BackgroundColor_001853da,uVar6);
  uVar6 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_Anchor_001853ea);
  uVar7 = FUN_0011e56c(uVar6);
  FUN_0013835e(DAT_0018a9b0,uVar6,uVar7,s__ctor_001853f1,0x32);
  FUN_001385c9(0,uVar7,&DAT_001853f7);
  FUN_001385c9(0,uVar7,s_Right_001853fc);
  FUN_001385c9(0,uVar7,s_AppendBottom_00185a2a + 6);
  FUN_00138656(uVar3,s_LayoutRule_00185402,uVar7);
  uVar7 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_TitleIdLabel_0018540d + 7);
  plVar8 = (long *)FUN_0011e56c(uVar7);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(plVar8);
  uVar7 = FUN_0011e5a2(s_TitleIdLabel_0018540d);
  FUN_00138534(plVar8,s_sceKernelGetThreadName_00185d27 + 0x12,uVar7);
  uVar7 = FUN_001264a2(_DAT_001854d4,_DAT_001854d4,_DAT_001854d4);
  FUN_00138305(plVar8,s_TextColor_0018541a,uVar7);
  uVar7 = FUN_001263da(0x16,0,3);
  FUN_00138305(plVar8,s_UIFont_00188a1b + 2,uVar7);
  uVar7 = FUN_0011d2f6(0,0);
  FUN_00138656(plVar8,s_TextShadow_00185424,uVar7);
  FUN_001386e0(plVar8,s_FitHeightToText_0018542f,1);
  FUN_001386e0(plVar8,s_EnableThemedColor_0018543f,0);
  FUN_001386e0(plVar8,s_EnableThemedShadowColor_00185451,0);
  FUN_0013876d(plVar8,s_MaxLineCount_00185469,1);
  if (((plVar8 != (long *)0x0) && ((long *)*plVar8 != (long *)0x0)) &&
     (lVar9 = *(long *)*plVar8, lVar9 != 0)) {
    FUN_00138797(lVar9,plVar8,s_HorizontalAlignment_00185476,1);
  }
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ == 1) {
LAB_00118800:
    FUN_00138534(plVar8,s_System_Text_00188dbc + 7,uVar4);
  }
  else {
    lVar9 = FUN_0011af54(lVar5,0,uVar4);
    if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ == 2) {
      if (lVar9 == 0) goto LAB_001188c2;
      uVar4 = FUN_0011e5a2(&DAT_0018548d,lVar9);
      FUN_00138534(plVar8,s_System_Text_00188dbc + 7,uVar4);
    }
    if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ == 3) {
      if (lVar9 == 0) goto LAB_001188c2;
      uVar4 = FUN_0011e5a2(&DAT_0018548a,lVar5,lVar9);
      goto LAB_00118800;
    }
  }
  uVar4 = FUN_0011e56c(uVar6);
  FUN_0013876d(uVar4,&DAT_001853f7,0);
  FUN_0013876d(uVar4,s_Right_001853fc,0);
  FUN_0013835e(DAT_0018a9b0,uVar6,uVar4,s__ctor_001853f1,0x30);
  FUN_00138656(plVar8,s_LayoutRule_00185402,uVar4);
  uVar4 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
  FUN_0013839c(DAT_0018a9c0,uVar4,uVar2,s_AppendChild_00185492,uVar3);
  FUN_0013839c(DAT_0018a9c0,uVar4,uVar3,s_AppendChild_00185492,plVar8);
LAB_001188c2:
                    /* WARNING: Could not recover jumptable at 0x001188d3. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar5);
  return;
}

