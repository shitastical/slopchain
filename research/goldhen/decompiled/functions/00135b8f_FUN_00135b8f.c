// FUN_00135b8f @ 00135b8f
// undefined FUN_00135b8f()


ulong FUN_00135b8f(long param_1,long param_2,undefined4 param_3,int *param_4)

{
  int iVar1;
  ulong uVar2;
  uint uVar3;
  int iVar4;
  undefined1 auStack_98 [28];
  int local_7c;
  
  if ((param_1 == 0) || (param_2 == 0)) {
    if (param_4 != (int *)0x0) {
      *param_4 = 0x18;
    }
  }
  else {
    FUN_001309e2(auStack_98);
    uVar2 = FUN_00130a72(auStack_98,param_1,param_2,param_3);
    if ((int)uVar2 != 0) {
      iVar1 = FUN_00135a9a(auStack_98,param_3);
      iVar4 = local_7c;
      if (iVar1 != 0) {
        iVar4 = 0;
      }
      uVar3 = (uint)(iVar1 != 0);
      uVar2 = FUN_0012b92b(auStack_98,uVar3);
      if ((int)uVar2 == 0) {
        if (iVar4 == 0) {
          iVar4 = local_7c;
        }
      }
      else {
        uVar2 = (ulong)uVar3;
      }
      if (param_4 == (int *)0x0) {
        return uVar2;
      }
      *param_4 = iVar4;
      return uVar2;
    }
    if (param_4 != (int *)0x0) {
      *param_4 = local_7c;
      return uVar2;
    }
  }
  return 0;
}

