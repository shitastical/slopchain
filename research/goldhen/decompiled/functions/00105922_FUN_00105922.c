// FUN_00105922 @ 00105922
// undefined FUN_00105922()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_00105922(undefined8 param_1,int param_2,int param_3,long param_4)

{
  int iVar1;
  long *in_GS_OFFSET;
  undefined8 local_20;
  long local_18;
  long local_10;
  
  local_18 = (long)param_2;
  local_10 = (long)param_3;
  if (param_4 == 0) {
    param_4 = *in_GS_OFFSET;
  }
  *(undefined8 *)(param_4 + 0x398) = 0;
  local_20 = param_1;
  iVar1 = (*_DAT_0019c708)(param_4,&local_20);
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_4 + 0x398);
  }
  else {
    iVar1 = -iVar1;
  }
  return iVar1;
}

