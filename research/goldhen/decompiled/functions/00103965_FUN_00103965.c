// FUN_00103965 @ 00103965
// undefined FUN_00103965()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long * FUN_00103965(long param_1)

{
  code *pcVar1;
  undefined2 uVar2;
  int iVar3;
  undefined8 uVar4;
  ulong extraout_RDX;
  long *plVar5;
  
  if (param_1 != 0) {
    uVar2 = FUN_00113620();
    FUN_001067b7(uVar2);
    plVar5 = (long *)*_DAT_0019c788;
    do {
      pcVar1 = _DAT_0019c960;
      uVar4 = (*_DAT_0019c950)(param_1);
      iVar3 = (*pcVar1)((long)plVar5 + (extraout_RDX & 0xffffffff),param_1,uVar4);
      if (iVar3 == 0) {
        return plVar5;
      }
      plVar5 = (long *)*plVar5;
    } while (plVar5 != (long *)0x0);
  }
  return (long *)0x0;
}

