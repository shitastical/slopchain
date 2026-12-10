// FUN_0010597e @ 0010597e
// undefined FUN_0010597e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_0010597e(int param_1,long param_2)

{
  int iVar1;
  long *in_GS_OFFSET;
  long local_10;
  
  local_10 = (long)param_1;
  if (param_2 == 0) {
    param_2 = *in_GS_OFFSET;
  }
  *(undefined8 *)(param_2 + 0x398) = 0;
  iVar1 = (*_DAT_0019c6d0)(param_2,&local_10);
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_2 + 0x398);
  }
  else {
    iVar1 = -iVar1;
  }
  return iVar1;
}

