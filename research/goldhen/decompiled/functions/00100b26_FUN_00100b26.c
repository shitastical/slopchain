// FUN_00100b26 @ 00100b26
// undefined FUN_00100b26()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_00100b26(int *param_1)

{
  int iVar1;
  bool bVar2;
  long local_10;
  
  bVar2 = false;
  if ((param_1 != (int *)0x0) && (*param_1 == 2)) {
    iVar1 = (*_DAT_0019c820)(param_1,&local_10);
    if (iVar1 == 0) {
      bVar2 = *(long *)(local_10 + 8) == 1;
    }
  }
  return bVar2;
}

