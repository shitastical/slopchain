// FUN_00118af8 @ 00118af8
// undefined FUN_00118af8()


void FUN_00118af8(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 in_RAX;
  
  *(undefined8 *)(param_1 + 0x2e) = param_3;
  (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(param_2,0xe,7);
                    /* WARNING: Could not recover jumptable at 0x00118b2b. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(param_2,param_1 + 0x28,0xe,in_RAX);
  return;
}

