// FUN_001136ca @ 001136ca
// undefined FUN_001136ca()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001136ca(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5)

{
  ushort uVar1;
  
  uVar1 = FUN_00113620();
  if ((uVar1 & 0xfffd) == 0x1f9) {
                    /* WARNING: Could not recover jumptable at 0x0011370d. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*_DAT_0019c8c0)();
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x0011371a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_0019c8b8)(param_1,param_2,param_3,param_4,param_5);
  return;
}

