/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_icon_image_box_decorator
 * address:    0x118452
 * size:       1175 bytes, 270 instructions, 20 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('BackgroundColor' is referenced only from this function)
 * evidence:   m_iconImageBox | m_decoratorParam | AppBrowseItem
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_icon_image_box_decorator @ 00118452
// undefined overlay_icon_image_box_decorator()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_icon_image_box_decorator(long param_1)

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
  uVar2 = overlay_sub_13850a(param_1,s_m_iconImageBox_0018532d);
  uVar3 = overlay_sub_13850a(param_1,s_m_decoratorParam_0018533c);
  uVar3 = overlay_sub_13850a(uVar3,s_AppBrowseItem_0018534d);
  uVar4 = overlay_sub_138095(uVar3,s_Show_TitleId_00187d64 + 5);
  cVar1 = sub_138251(uVar3,s_IsFolder_0018535b);
  lVar5 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar4);
  if ((lVar5 == 0) || (cVar1 != '\0')) {
    return;
  }
  uVar10 = overlay_sub_1382a9(uVar2,s_GetTextWidth_00185569 + 7);
  uVar3 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_SystemAreaPanel_00188834 + 10);
  uVar3 = shellui_sub_11e56c(uVar3);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(uVar3);
  uVar6 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)(uVar4);
  uVar6 = overlay_sub_11e5a2(s__s__s__s_00184fbd + 3,s_TitleIdPanel_00185364,uVar6);
  overlay_sub_138534(uVar3,s_sceKernelGetThreadName_00185d27 + 0x12,uVar6);
  overlay_sub_1385c9(uVar10,uVar3,s_GetTextWidth_00185569 + 7);
  overlay_sub_1385c9(DAT_001854cc,uVar3,s_GetTextHeight_00186698 + 7);
  uVar6 = uicolor_ctor(0,0,0,DAT_001854d0);
  overlay_sub_138305(uVar3,s_BackgroundColor_001853da,uVar6);
  uVar6 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_Anchor_001853ea);
  uVar7 = shellui_sub_11e56c(uVar6);
  sub_13835e(DAT_0018a9b0,uVar6,uVar7,s__ctor_001853f1,0x32);
  overlay_sub_1385c9(0,uVar7,&DAT_001853f7);
  overlay_sub_1385c9(0,uVar7,s_Right_001853fc);
  overlay_sub_1385c9(0,uVar7,s_AppendBottom_00185a2a + 6);
  sub_138656(uVar3,s_LayoutRule_00185402,uVar7);
  uVar7 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_TitleIdLabel_0018540d + 7);
  plVar8 = (long *)shellui_sub_11e56c(uVar7);
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(plVar8);
  uVar7 = overlay_sub_11e5a2(s_TitleIdLabel_0018540d);
  overlay_sub_138534(plVar8,s_sceKernelGetThreadName_00185d27 + 0x12,uVar7);
  uVar7 = uicolor_ctor(_DAT_001854d4,_DAT_001854d4,_DAT_001854d4);
  overlay_sub_138305(plVar8,s_TextColor_0018541a,uVar7);
  uVar7 = uifont_ctor(0x16,0,3);
  overlay_sub_138305(plVar8,s_UIFont_00188a1b + 2,uVar7);
  uVar7 = config_shadow_settings(0,0);
  sub_138656(plVar8,s_TextShadow_00185424,uVar7);
  sysinfo_sub_1386e0(plVar8,s_FitHeightToText_0018542f,1);
  sysinfo_sub_1386e0(plVar8,s_EnableThemedColor_0018543f,0);
  sysinfo_sub_1386e0(plVar8,s_EnableThemedShadowColor_00185451,0);
  sub_13876d(plVar8,s_MaxLineCount_00185469,1);
  if (((plVar8 != (long *)0x0) && ((long *)*plVar8 != (long *)0x0)) &&
     (lVar9 = *(long *)*plVar8, lVar9 != 0)) {
    overlay_sub_138797(lVar9,plVar8,s_HorizontalAlignment_00185476,1);
  }
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ == 1) {
LAB_00118800:
    overlay_sub_138534(plVar8,s_System_Text_00188dbc + 7,uVar4);
  }
  else {
    lVar9 = sub_11af54(lVar5,0,uVar4);
    if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ == 2) {
      if (lVar9 == 0) goto LAB_001188c2;
      uVar4 = overlay_sub_11e5a2(&DAT_0018548d,lVar9);
      overlay_sub_138534(plVar8,s_System_Text_00188dbc + 7,uVar4);
    }
    if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._5_4_ == 3) {
      if (lVar9 == 0) goto LAB_001188c2;
      uVar4 = overlay_sub_11e5a2(&DAT_0018548a,lVar5,lVar9);
      goto LAB_00118800;
    }
  }
  uVar4 = shellui_sub_11e56c(uVar6);
  sub_13876d(uVar4,&DAT_001853f7,0);
  sub_13876d(uVar4,s_Right_001853fc,0);
  sub_13835e(DAT_0018a9b0,uVar6,uVar4,s__ctor_001853f1,0x30);
  sub_138656(plVar8,s_LayoutRule_00185402,uVar4);
  uVar4 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
  sub_13839c(DAT_0018a9c0,uVar4,uVar2,s_AppendChild_00185492,uVar3);
  sub_13839c(DAT_0018a9c0,uVar4,uVar3,s_AppendChild_00185492,plVar8);
LAB_001188c2:
                    /* WARNING: Could not recover jumptable at 0x001188d3. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar5);
  return;
}

