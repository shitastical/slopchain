// FUN_00138fb3 @ 00138fb3
// undefined FUN_00138fb3()


void FUN_00138fb3(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6)

{
  code *UNRECOVERED_JUMPTABLE_00;
  
  UNRECOVERED_JUMPTABLE_00 = (code *)FUN_0011e7be(param_1,param_2,param_4,2);
  if (UNRECOVERED_JUMPTABLE_00 == (code *)0x0) {
    return;
  }
  if (param_3 != 0) {
                    /* WARNING: Could not recover jumptable at 0x00138fea. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(param_3,param_5,param_6);
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x00138ff7. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*UNRECOVERED_JUMPTABLE_00)(param_5,param_6);
  return;
}

