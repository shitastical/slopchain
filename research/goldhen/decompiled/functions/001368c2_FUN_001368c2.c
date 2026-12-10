// FUN_001368c2 @ 001368c2
// undefined FUN_001368c2()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001368c2(long param_1)

{
  if (param_1 != 0) {
    if (*(int *)(param_1 + 0x14) == 2) {
      FUN_00133c98();
    }
    if (*(int *)(param_1 + 0x14) - 2U < 2) {
      FUN_0012d54a(param_1);
      FUN_00133f6c(param_1);
    }
    if (*(int *)(param_1 + 0x14) == 1) {
      FUN_001309f9(param_1);
    }
                    /* WARNING: Could not recover jumptable at 0x00136907. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*ram0x0018a690)(param_1);
    return;
  }
  return;
}

