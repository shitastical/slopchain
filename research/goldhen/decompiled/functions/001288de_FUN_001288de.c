// FUN_001288de @ 001288de
// undefined FUN_001288de()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_001288de(long param_1,undefined8 param_2)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 local_20 [2];
  
  uVar2 = FUN_0011c085(0x18);
  FUN_001288ac(uVar2);
  local_20[0] = uVar2;
  iVar1 = FUN_0011be38(*(undefined8 *)(param_1 + 8),param_2,local_20);
  if (iVar1 == 0) {
    (*ram0x0018a690)(local_20[0]);
  }
  return iVar1 == 0;
}

