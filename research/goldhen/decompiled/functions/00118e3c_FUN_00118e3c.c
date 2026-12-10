// FUN_00118e3c @ 00118e3c
// undefined FUN_00118e3c()


void FUN_00118e3c(int *param_1)

{
  long lVar1;
  
  if (*(long *)(param_1 + 2) == 0) {
    return;
  }
  if (*param_1 == 0) {
    (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)
              (*(undefined8 *)(param_1 + 6),*(long *)(param_1 + 4) + -0xe,7);
    lVar1 = *(long *)(param_1 + 4) + -0xe;
  }
  else {
    if (*param_1 != 1) {
      return;
    }
    (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)
              (*(undefined8 *)(param_1 + 6),*(long *)(param_1 + 4) + -5,7);
    lVar1 = *(long *)(param_1 + 4) + -5;
  }
                    /* WARNING: Could not recover jumptable at 0x00118e9e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
            (*(undefined8 *)(param_1 + 6),*(undefined8 *)(param_1 + 2),lVar1);
  return;
}

