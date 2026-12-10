// FUN_00130a72 @ 00130a72
// undefined FUN_00130a72()


undefined4 FUN_00130a72(ulong *param_1,long param_2,ulong param_3,undefined4 param_4)

{
  ulong uVar1;
  int iVar2;
  
  if (param_2 == 0) {
    if (param_1 != (ulong *)0x0) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    }
  }
  else if (param_3 < 0x16) {
    if (param_1 != (ulong *)0x0) {
      *(undefined4 *)((long)param_1 + 0x1c) = 8;
    }
  }
  else {
    iVar2 = FUN_0012bf4b(param_1,param_4);
    if (iVar2 != 0) {
      *param_1 = param_3;
      param_1[9] = (ulong)&LAB_0012ba2a;
      uVar1 = param_1[0xd];
      *(undefined4 *)(param_1 + 3) = 2;
      param_1[0xc] = (ulong)param_1;
      param_1[0xb] = 0;
      *(ulong *)(uVar1 + 0x88) = param_3;
      *(long *)(uVar1 + 0x80) = param_2;
      iVar2 = FUN_0012c58a(param_1,param_4);
      if (iVar2 == 0) {
        FUN_0012b92b(param_1,0);
        return 0;
      }
      return 1;
    }
  }
  return 0;
}

