// FUN_0010232f @ 0010232f
// undefined FUN_0010232f()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0010232f(long param_1)

{
  int iVar1;
  long lVar2;
  
  lVar2 = (*_DAT_0019c950)();
  if (((lVar2 != 0) && (*(long *)(param_1 + 0x20) != 0)) &&
     (lVar2 = FUN_00103965(param_1), lVar2 != 0)) {
    iVar1 = FUN_001046d5(lVar2,*(undefined8 *)(param_1 + 0x20),0);
    *(long *)(param_1 + 0x28) = (long)iVar1;
    return 0;
  }
  return 1;
}

