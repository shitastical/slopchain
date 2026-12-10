// FUN_0011ffd8 @ 0011ffd8
// undefined FUN_0011ffd8()


void FUN_0011ffd8(undefined8 param_1)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  undefined4 *puVar5;
  long *plVar6;
  long lVar7;
  undefined1 local_238 [520];
  
  uVar3 = FUN_001276ce(s_payloader_autorun_top_label_00187746,s_PayLoader_AutoRun_Queue_0018772e,
                       0x1e);
  FUN_00127450(uVar3);
  FUN_0011fb0c();
  plVar6 = DAT_0018aa08;
  if (DAT_0018aa08 == (long *)0x0) {
    FUN_0011ffaa(param_1);
    return;
  }
  do {
    lVar1 = *(long *)plVar6[2];
    if (lVar1 != 0) {
      lVar4 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._16_8_)(lVar1,0x2f);
      lVar7 = lVar1;
      if (lVar4 != 0) {
        lVar7 = lVar4 + 1;
      }
      iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                        (lVar1,s__user__00185706,6);
      lVar4 = lVar1 + 5;
      if ((iVar2 != 0) &&
         (iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                            (lVar1,s__mnt__00187762,5), lVar4 = lVar1, iVar2 == 0)) {
        lVar4 = lVar1 + 4;
      }
      FUN_00120752(lVar1,local_238);
      uVar3 = FUN_00126eec(lVar1,lVar7,lVar4,&DAT_00188e82,local_238);
      FUN_00127450(uVar3);
      puVar5 = (undefined4 *)FUN_0011c085(0x30);
      uVar3 = DAT_0018a948;
      *puVar5 = 0;
      *(undefined1 *)(puVar5 + 4) = 1;
      *(undefined8 *)(puVar5 + 8) = 0;
      *(undefined1 **)(puVar5 + 6) = &LAB_00120402;
      *(undefined1 **)(puVar5 + 10) = &LAB_0011fccd;
      FUN_0011bd1f(uVar3,lVar1);
    }
    plVar6 = (long *)*plVar6;
  } while (plVar6 != (long *)0x0);
  FUN_0011fda4(param_1,1);
  return;
}

