// FUN_00135c3f @ 00135c3f
// undefined FUN_00135c3f()


ulong FUN_00135c3f(long param_1,undefined4 param_2,int *param_3)

{
  int iVar1;
  ulong uVar2;
  uint uVar3;
  int iVar4;
  undefined1 auStack_98 [28];
  int local_7c;
  
  if (param_1 == 0) {
    if (param_3 != (int *)0x0) {
      *param_3 = 0x18;
    }
  }
  else {
    FUN_001309e2(auStack_98);
    uVar2 = FUN_00130b22(auStack_98,param_1,param_2,0,0);
    if ((int)uVar2 != 0) {
      iVar1 = FUN_00135a9a(auStack_98,param_2);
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
      if (param_3 == (int *)0x0) {
        return uVar2;
      }
      *param_3 = iVar4;
      return uVar2;
    }
    if (param_3 != (int *)0x0) {
      *param_3 = local_7c;
      return uVar2;
    }
  }
  return 0;
}

