// FUN_00129a18 @ 00129a18
// undefined FUN_00129a18()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00129a18(undefined8 *param_1,char param_2)

{
  FUN_0012999e(param_1[2]);
  if (param_2 != '\0') {
    (*ram0x0018a690)(*param_1);
  }
                    /* WARNING: Could not recover jumptable at 0x00129a41. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a690)(param_1);
  return;
}

