// FUN_00128ff3 @ 00128ff3
// undefined FUN_00128ff3()


void FUN_00128ff3(long param_1,long param_2,ulong param_3)

{
  long lVar1;
  long lVar2;
  ulong uVar3;
  undefined1 auStack_48 [24];
  
  for (uVar3 = 0; lVar1 = param_2 + uVar3, uVar3 < param_3; uVar3 = uVar3 + 0x10) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(auStack_48,lVar1,0x10);
    FUN_00128cf8(lVar1,param_1);
    lVar2 = 0;
    do {
      *(byte *)(lVar1 + lVar2) = *(byte *)(lVar1 + lVar2) ^ *(byte *)(param_1 + 0xf0 + lVar2);
      lVar2 = lVar2 + 1;
    } while (lVar2 != 0x10);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_1 + 0xf0,auStack_48,0x10);
  }
  return;
}

