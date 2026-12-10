// FUN_00105c68 @ 00105c68
// undefined FUN_00105c68()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long FUN_00105c68(int param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,long param_5)

{
  int iVar1;
  long lVar2;
  long *in_GS_OFFSET;
  long local_28;
  undefined8 local_20;
  undefined8 local_18;
  undefined8 local_10;
  
  local_28 = (long)param_1;
  if (param_5 == 0) {
    param_5 = *in_GS_OFFSET;
  }
  *(undefined8 *)(param_5 + 0x398) = 0;
  local_20 = param_2;
  local_18 = param_3;
  local_10 = param_4;
  iVar1 = (*_DAT_0019c6d8)(param_5,&local_28);
  if (iVar1 == 0) {
    lVar2 = *(long *)(param_5 + 0x398);
  }
  else {
    lVar2 = (long)-iVar1;
  }
  return lVar2;
}

