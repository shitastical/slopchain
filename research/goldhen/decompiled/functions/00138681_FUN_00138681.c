// FUN_00138681 @ 00138681
// undefined FUN_00138681()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8
FUN_00138681(long param_1,long param_2,undefined8 param_3,undefined1 param_4,undefined8 param_5)

{
  undefined8 in_RAX;
  long lVar1;
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  if (param_1 == 0) {
    return in_RAX;
  }
  lVar1 = (*ram0x0018a4a0)(param_1,param_3);
  if (lVar1 != 0) {
    lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._25_8_)(lVar1);
    if (lVar1 != 0) {
      auVar3 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)(DAT_0018a9d0,lVar1);
      UNRECOVERED_JUMPTABLE_00 = auVar3._0_8_;
      if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
        if (param_2 != 0) {
                    /* WARNING: Could not recover jumptable at 0x001386d2. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          uVar2 = (*UNRECOVERED_JUMPTABLE_00)(param_2,param_4,auVar3._8_8_,param_5);
          return uVar2;
        }
                    /* WARNING: Could not recover jumptable at 0x001386d9. Too many branches */
                    /* WARNING: Treating indirect jump as call */
        uVar2 = (*UNRECOVERED_JUMPTABLE_00)(param_4,param_4,param_5);
        return uVar2;
      }
    }
  }
  return param_5;
}

