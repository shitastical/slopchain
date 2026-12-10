// FUN_001153be @ 001153be
// undefined FUN_001153be()


void FUN_001153be(long param_1)

{
  byte bVar1;
  int iVar2;
  long *plVar3;
  long lVar4;
  long lVar5;
  undefined8 uVar6;
  undefined8 *puVar7;
  undefined1 local_138 [264];
  
  FUN_00114866(local_138);
  plVar3 = (long *)FUN_00117b89();
  FUN_00117c39(plVar3,local_138);
  FUN_00115388(param_1);
  lVar4 = FUN_0011810b(plVar3,s_GoldHEN_Auto_Apply_Cheats_0018501d,s_CheatFile_00185013);
  if (lVar4 != 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(param_1,lVar4,0xff);
  }
  for (lVar4 = 0; (int)lVar4 < *(int *)(*plVar3 + 0x10); lVar4 = lVar4 + 1) {
    puVar7 = (undefined8 *)(lVar4 * 0x10 + *(long *)(*plVar3 + 8));
    iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (*puVar7,s_CheatFile_00185013);
    if (iVar2 != 0) {
      iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (puVar7[1],s__user_data_cache0001_00187cb5 + 0x13);
      if (iVar2 == 0) {
        bVar1 = *(char *)(param_1 + 0x110) + 1;
        *(byte *)(param_1 + 0x110) = bVar1;
        lVar5 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                          (*(undefined8 *)(param_1 + 0x108),(ulong)bVar1 << 3);
        bVar1 = *(byte *)(param_1 + 0x110);
        *(long *)(param_1 + 0x108) = lVar5;
        uVar6 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(*puVar7);
        *(undefined8 *)(lVar5 + -8 + (ulong)bVar1 * 8) = uVar6;
      }
    }
  }
  FUN_00117bb9(plVar3);
  return;
}

