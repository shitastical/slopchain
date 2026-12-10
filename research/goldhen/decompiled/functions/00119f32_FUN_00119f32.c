// FUN_00119f32 @ 00119f32
// undefined FUN_00119f32()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_00119f32(undefined8 param_1)

{
  int iVar1;
  bool bVar2;
  char *local_118;
  long local_110;
  undefined1 local_108 [256];
  
  local_118 = (char *)0x0;
  local_110 = 0;
  (*ram0x0018a668)(local_108,0x100,s__user_data_GoldHEN_patches_setti_001857c8,param_1);
  (*ram0x0018a8d0)(local_108,0x1ff);
  iVar1 = FUN_00127b39(local_108,&local_118,&local_110,0);
  bVar2 = false;
  if (iVar1 == 0) {
    if (local_110 != 0) {
      bVar2 = *local_118 == '1';
    }
    (*ram0x0018a690)();
  }
  return bVar2;
}

