// FUN_001050a9 @ 001050a9
// undefined FUN_001050a9()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_001050a9(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  long lVar2;
  ulong uVar3;
  long local_40;
  ulong local_38;
  undefined8 local_30 [2];
  
  iVar1 = FUN_00104f11(param_1,param_2,0,local_30,param_3);
  if (((iVar1 != 0) || (iVar1 = FUN_001039ef(param_1,&local_40,&local_38), iVar1 != 0)) ||
     (uVar3 = 0, lVar2 = local_40, local_40 == 0)) {
    return true;
  }
  do {
    if (local_38 <= uVar3) {
LAB_00105147:
      FUN_00104fd1(param_1,s_libSceUserService_sprx_0019af49);
      iVar1 = FUN_00103ee0(param_1,local_30[0],0);
      return iVar1 != 0;
    }
    if ((*(short *)(lVar2 + 0x38) == 5) &&
       (iVar1 = (*_DAT_0019c960)(lVar2,s_executable_0019ad9f,10), iVar1 == 0)) {
      FUN_00103e75(param_1,*(long *)(lVar2 + 0x20),*(long *)(lVar2 + 0x28) - *(long *)(lVar2 + 0x20)
                   ,7);
      goto LAB_00105147;
    }
    uVar3 = uVar3 + 1;
    lVar2 = lVar2 + 0x3a;
  } while( true );
}

