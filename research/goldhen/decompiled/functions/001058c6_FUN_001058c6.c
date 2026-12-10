// FUN_001058c6 @ 001058c6
// undefined FUN_001058c6()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_001058c6(int param_1,undefined8 param_2,int param_3,long param_4)

{
  int iVar1;
  long *in_GS_OFFSET;
  long local_20;
  undefined8 local_18;
  long local_10;
  
  local_20 = (long)param_1;
  local_10 = (long)param_3;
  if (param_4 == 0) {
    param_4 = *in_GS_OFFSET;
  }
  *(undefined8 *)(param_4 + 0x398) = 0;
  local_18 = param_2;
  iVar1 = (*_DAT_0019c718)(param_4,&local_20);
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_4 + 0x398);
  }
  else {
    iVar1 = -iVar1;
  }
  return iVar1;
}

