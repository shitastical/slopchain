// FUN_00105178 @ 00105178
// undefined FUN_00105178()


undefined4 FUN_00105178(long param_1,long param_2)

{
  long lVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  ulong uVar5;
  long lVar6;
  
  if (((param_1 == 0) || (*(int *)(param_1 + 0xb0) == 0)) &&
     (param_1 = FUN_00103965(s_SceSpZeroConf_0019af60), param_1 == 0)) {
    return 1;
  }
  if (*(int *)(param_1 + 0xb0) == 0) {
    return 1;
  }
  if (param_2 == 0) {
    return 1;
  }
  lVar1 = *(long *)(param_1 + 0x10);
  if (lVar1 == 0) {
    return 1;
  }
  FUN_00113dbd(lVar1,0);
  iVar2 = FUN_00105922(param_2,0,0,lVar1);
  if (iVar2 < 0) {
    return 1;
  }
  uVar5 = FUN_00105c09(iVar2,0,2,lVar1);
  if (uVar5 != 0) {
    FUN_00105c09(iVar2,0,0,lVar1);
    lVar6 = FUN_00113e99(uVar5 & 0xffffffff);
    if (lVar6 != 0) {
      iVar3 = FUN_0010586a(iVar2,lVar6,uVar5 & 0xffffffff,lVar1);
      if (-1 < iVar3) {
        FUN_0010597e(iVar2,lVar1);
        iVar2 = FUN_00104a23(lVar6,uVar5);
        if (iVar2 == 0) {
          uVar4 = FUN_00104fc3(param_1,lVar6,uVar5);
        }
        else {
          uVar4 = 2;
          if (iVar2 == 1) {
            uVar4 = FUN_001050a9(param_1,lVar6,0);
          }
        }
        FUN_00113eb1(lVar6);
        return uVar4;
      }
      goto LAB_001052a8;
    }
  }
  lVar6 = 0;
LAB_001052a8:
  FUN_0010597e(iVar2,lVar1);
  if (lVar6 != 0) {
    FUN_00113eb1(lVar6);
  }
  return 1;
}

