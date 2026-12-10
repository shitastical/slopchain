// FUN_0012999e @ 0012999e
// undefined FUN_0012999e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0012999e(undefined8 *param_1)

{
  long *plVar1;
  
  if (param_1 != (undefined8 *)0x0) {
    FUN_00129788(*param_1);
    if (param_1[1] != 0) {
      FUN_00129788();
    }
    plVar1 = (long *)param_1[2];
    if (plVar1 != (long *)0x0) {
      for (; *plVar1 != 0; plVar1 = plVar1 + 1) {
        FUN_001298cf();
      }
      (*ram0x0018a690)(param_1[2]);
    }
    plVar1 = (long *)param_1[3];
    if (plVar1 != (long *)0x0) {
      for (; *plVar1 != 0; plVar1 = plVar1 + 1) {
        FUN_0012999e();
      }
      (*ram0x0018a690)(param_1[3]);
    }
                    /* WARNING: Could not recover jumptable at 0x00129a11. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*ram0x0018a690)(param_1);
    return;
  }
  return;
}

