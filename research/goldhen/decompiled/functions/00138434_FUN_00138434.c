// FUN_00138434 @ 00138434
// undefined FUN_00138434()


undefined1  [16]
FUN_00138434(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
            undefined4 param_5,ulong param_6)

{
  code *UNRECOVERED_JUMPTABLE_00;
  undefined1 auVar1 [16];
  
  UNRECOVERED_JUMPTABLE_00 = (code *)FUN_0011e7be(param_1,param_2,param_4,1);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    auVar1._8_8_ = 0;
    auVar1._0_8_ = param_6;
    return auVar1 << 0x40;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138464. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    auVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5);
    return auVar1;
  }
                    /* WARNING: Could not recover jumptable at 0x0013846c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  auVar1 = (*UNRECOVERED_JUMPTABLE_00)(param_5);
  return auVar1;
}

