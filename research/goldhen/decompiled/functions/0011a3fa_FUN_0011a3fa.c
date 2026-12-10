// FUN_0011a3fa @ 0011a3fa
// undefined FUN_0011a3fa()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] FUN_0011a3fa(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  undefined8 uVar5;
  code *pcVar6;
  undefined8 uVar7;
  undefined8 unaff_RBX;
  ulong uVar8;
  undefined8 in_R8;
  undefined8 unaff_R12;
  ulong uVar9;
  undefined1 auVar10 [16];
  undefined1 *puVar11;
  
  uVar9 = CONCAT71((int7)((ulong)unaff_R12 >> 8),s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0x24]);
  if ((s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0x24] == '\0') &&
     (uVar8 = CONCAT71((int7)((ulong)unaff_RBX >> 8),DAT_0018aa78), DAT_0018aa78 != '\0')) {
    uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_AppSystem_00185585,s_LayerManager_00185578);
    uVar2 = FUN_0011e5a2(&DAT_0018559f);
    lVar3 = FUN_00138cbb(DAT_0018a9c0,uVar1,0,s_FindContainerSceneByPath_001855a4,uVar2);
    if (lVar3 != 0) {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4._20_8_ = FUN_001380ed(lVar3,s_RootWidget_001855bd)
      ;
      uVar1 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_m_iconImageBox_0018532d + 6);
      lVar3 = FUN_0011e56c(uVar1);
      (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._21_8_)(lVar3);
      uVar2 = FUN_0011e5a2(s_GoldHEN_Scanline_0018586b);
      FUN_001381ec(uVar1,lVar3,s_sceKernelGetThreadName_00185d27 + 0x12,uVar2);
      FUN_0013855f(DAT_001858d0,uVar1,lVar3,s_GetTextWidth_00185569 + 7);
      FUN_0013855f(_DAT_001858d4,uVar1,lVar3,s_GetTextHeight_00186698 + 7);
      FUN_0013855f(0,uVar1,lVar3,&DAT_0018591e);
      FUN_0013855f(0,uVar1,lVar3,&DAT_00185576);
      FUN_00138681(uVar1,lVar3,s_Focusable_0018587c,0);
      FUN_00138681(uVar1,lVar3,s_SysInfos_CPU_Usage_AVG_Visible_00187e28 + 0x17,1);
      FUN_0011a2d2(lVar3);
      uVar2 = FUN_0011e562(DAT_0018a9b0,DAT_0018a960,s_AssetManager_00185886);
      lVar4 = FUN_0011e56c(uVar2);
      uVar5 = FUN_0011e5a2(s_GoldHEN_AssetManagaer_00185893);
      uVar7 = 2;
      pcVar6 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar2,s__ctor_001853f1);
      if (pcVar6 != (code *)0x0) {
        if (lVar4 == 0) {
          (*pcVar6)(uVar5,10000000);
        }
        else {
          (*pcVar6)(lVar4,uVar5,10000000);
        }
      }
      uVar5 = FUN_0011c085(0x40);
      FUN_00118ea8(uVar5);
      puVar11 = &LAB_0011a1ba;
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4._28_8_ = uVar5;
      FUN_00118dec(uVar5,DAT_0018a9c8,s_Sce_PlayStation_Core_Graphics_0018584d,s_PsmTexture_00185842
                   ,s_FromFile_001858a9,5,&LAB_0011a1ba,uVar7);
      uVar5 = FUN_0011e5a2(s__GoldHEN_overlays_scanlines_ovl_00185818);
      uVar2 = FUN_00138cbb(DAT_0018a9c0,uVar2,lVar4,s_LoadImageAsset_001858b2,uVar5);
      FUN_001385f1(uVar1,lVar3,s_FromImage_00185838 + 4,uVar2);
      uVar2 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
      uVar1 = s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4._20_8_;
      pcVar6 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar2,s_AppendChild_00185492,1);
      if (pcVar6 != (code *)0x0) {
        if (uVar1 == 0) {
          (*pcVar6)(lVar3,puVar11);
        }
        else {
          (*pcVar6)(uVar1,lVar3);
        }
      }
      pcVar6 = (code *)FUN_0011e7be(DAT_0018a9c0,uVar2,s_sendToBack_001858c1,0);
      if (pcVar6 != (code *)0x0) {
        if (lVar3 == 0) {
          (*pcVar6)();
        }
        else {
          (*pcVar6)(lVar3);
        }
      }
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0x24] = '\x01';
      uVar9 = uVar8 & 0xffffffff;
    }
  }
  auVar10._0_8_ = uVar9 & 0xffffffff;
  auVar10._8_8_ = in_R8;
  return auVar10;
}

