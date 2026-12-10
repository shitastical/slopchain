// FUN_001189c8 @ 001189c8
// undefined FUN_001189c8()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001189c8(void)

{
  undefined8 uVar1;
  long lVar2;
  ulong uVar3;
  undefined8 *puVar4;
  
  uVar1 = FUN_0011e562(DAT_0018a9c0,s_Sce_Vsh_ShellUI_TopMenu_001853a7,
                       s_ContentsAreaManager_00185393);
  lVar2 = FUN_0011e90e(uVar1,10);
  if (lVar2 != 0) {
    uVar1 = FUN_0013850a(lVar2,s_m_scene_001853bf);
    uVar1 = FUN_00138475(uVar1,s_m_contentsGridList_001853c7);
    uVar3 = (*ram0x0018a438)(uVar1);
    if (1 < uVar3) {
      puVar4 = (undefined8 *)
               (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._29_8_)(uVar1,8,0);
      FUN_00118924(*puVar4);
      puVar4 = (undefined8 *)
               (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._29_8_)(uVar1,8,1);
      FUN_00118924(*puVar4);
      return;
    }
  }
  return;
}

