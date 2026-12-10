// FUN_00118c68 @ 00118c68
// undefined FUN_00118c68()


undefined8 FUN_00118c68(undefined4 *param_1,char *param_2,long param_3)

{
  int iVar1;
  undefined8 uVar2;
  uint uVar3;
  ulong uVar4;
  long local_50 [4];
  byte local_2e;
  
  if (param_2 == (char *)0x0) {
    return 0;
  }
  if (param_3 != 0) {
    uVar3 = 0;
    do {
      iVar1 = FUN_0011b5c9(param_2 + uVar3,local_50);
      if ((local_2e & 0x10) != 0) {
        return 0;
      }
      uVar3 = uVar3 + iVar1;
    } while (uVar3 < 5);
    if ((*param_2 == *(char *)((long)param_1 + 0x36)) && (uVar3 == 5)) {
      uVar3 = *(uint *)(param_2 + 1);
      *param_1 = 0;
      uVar2 = FUN_00118b70(param_1,param_2 + (ulong)uVar3 + 5,param_3);
      return uVar2;
    }
    iVar1 = FUN_0011b522(param_2,0xe,local_50);
    if ((-1 < iVar1) && (local_50[0] != 0)) {
      FUN_00118af8(param_1,local_50[0],param_3);
      uVar4 = (ulong)uVar3;
      *(char **)(param_1 + 6) = param_2;
      *(long *)(param_1 + 8) = local_50[0];
      uVar2 = (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(param_2,uVar4,7);
      *(ulong *)(param_1 + 4) = uVar4 + 0xe;
      iVar1 = (*(code *)s__data_rel_ro_local_0018a8f8._0_8_)
                        (0,uVar4 + 0xe,7,0x1002,0xffffffff,0,param_1 + 2);
      if ((-1 < iVar1) && (*(long *)(param_1 + 2) != 0)) {
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                  (*(long *)(param_1 + 2),param_2,uVar4,uVar2);
        FUN_00118af8(param_1,*(long *)(param_1 + 2) + uVar4,param_2 + uVar4);
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_2,0x90,uVar4);
        FUN_00118b32(param_1,param_2,local_50[0]);
        return *(undefined8 *)(param_1 + 2);
      }
    }
  }
  return 0;
}

