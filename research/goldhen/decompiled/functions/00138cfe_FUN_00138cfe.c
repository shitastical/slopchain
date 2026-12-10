// FUN_00138cfe @ 00138cfe
// undefined FUN_00138cfe()


undefined8
FUN_00138cfe(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined4 param_5,undefined8 param_6,undefined8 param_7)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar1;
  undefined8 in_R10;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)FUN_0011e7be(param_1,param_2,param_4,3);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return in_R10;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138d44. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5,param_6,param_7,in_R10);
    return uVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x00138d56. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_5,param_6,param_7,in_R10);
  return uVar1;
}

