// FUN_00125668 @ 00125668
// undefined FUN_00125668()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00125668(undefined8 param_1,int param_2,int *param_3,int *param_4,int *param_5)

{
  int iVar1;
  int local_20;
  int local_1c;
  
  local_20 = 0;
  local_1c = 0;
  iVar1 = (*ram0x0018a810)(param_1,(long)param_2,&local_20,&local_1c);
  if (iVar1 != -1) {
    if (param_3 != (int *)0x0) {
      *param_3 = local_20 - local_1c;
    }
    if (param_4 != (int *)0x0) {
      *param_4 = local_1c;
    }
    if (param_5 != (int *)0x0) {
      *param_5 = local_20;
    }
  }
  return;
}

