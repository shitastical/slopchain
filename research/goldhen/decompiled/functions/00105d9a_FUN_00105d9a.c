// FUN_00105d9a @ 00105d9a
// undefined FUN_00105d9a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long * FUN_00105d9a(long *param_1,long param_2,long param_3,long param_4,long param_5)

{
  int iVar1;
  uint uVar2;
  ulong uVar3;
  ulong unaff_R13;
  long unaff_R15;
  undefined1 local_5d [34];
  byte local_3b;
  
  if ((param_2 == 0) || (param_3 == 0)) {
    unaff_R15 = 0;
  }
  else {
    uVar3 = 0;
    do {
      iVar1 = FUN_0010114b(uVar3 + param_2,local_5d);
      if ((local_3b & 0x10) != 0) goto LAB_00105e68;
      uVar2 = (int)uVar3 + iVar1;
      uVar3 = (ulong)uVar2;
    } while (uVar2 < 0xe);
    unaff_R13 = (ulong)(uVar2 + 0xe);
    unaff_R15 = FUN_00113e77(unaff_R13);
    param_4 = param_3;
    param_5 = param_2;
    if (unaff_R15 != 0) {
      (*_DAT_0019c970)(unaff_R15,param_2,uVar3);
      FUN_00105d7a(unaff_R15 + uVar3,param_2 + uVar3);
      FUN_00105d7a(param_2,param_3);
    }
  }
LAB_00105e68:
  param_1[2] = unaff_R15;
  param_1[3] = unaff_R13;
  *param_1 = param_5;
  param_1[1] = param_4;
  return param_1;
}

