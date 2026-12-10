// FUN_001019fc @ 001019fc
// undefined FUN_001019fc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_001019fc(undefined8 param_1,undefined8 *param_2)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 local_20;
  
  local_20 = 0;
  uVar3 = 1;
  iVar1 = FUN_00103d45(param_1,&local_20,param_2[1],param_2[2]);
  if (iVar1 == 0) {
    uVar3 = 0;
    *param_2 = local_20;
    lVar2 = (*_DAT_0019c950)(param_2 + 3);
    if (lVar2 != 0) {
      FUN_00103b13(param_1,*param_2,param_2[1],7,param_2 + 3);
    }
  }
  return uVar3;
}

