// FUN_001147fa @ 001147fa
// undefined FUN_001147fa()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001147fa(undefined8 param_1)

{
  int iVar1;
  
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_,s_eboot_bin_00184fb3);
  if (iVar1 == 0) {
                    /* WARNING: Could not recover jumptable at 0x0011483f. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*ram0x0018a668)(param_1,0x100,s__s__s__s_00184fbd + 3,
                     s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_,
                     s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_);
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x00114862. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a668)(param_1,0x100,s__s__s__s_00184fbd,
                   s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_,
                   s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_,
                   s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_);
  return;
}

