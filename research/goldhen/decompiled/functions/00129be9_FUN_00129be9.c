// FUN_00129be9 @ 00129be9
// undefined FUN_00129be9()


void FUN_00129be9(undefined8 *param_1,undefined8 param_2,ulong param_3)

{
  if (param_1 != (undefined8 *)0x0) {
    if ((ulong)param_1[1] < param_3) {
      param_3 = param_1[1];
    }
                    /* WARNING: Could not recover jumptable at 0x00129c06. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_2,*param_1,param_3);
    return;
  }
  return;
}

