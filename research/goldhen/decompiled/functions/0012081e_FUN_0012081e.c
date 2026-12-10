// FUN_0012081e @ 0012081e
// undefined FUN_0012081e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0012081e(long param_1,char param_2)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar5;
  undefined8 local_30;
  
  lVar1 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4);
  if (lVar1 != 0) {
    lVar2 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(lVar1,s_Square_0018769f);
    if (lVar2 != 0) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._3_8_)(DAT_0018a9d0,lVar1);
      if (lVar1 != 0) {
        (*ram0x0018a3d0)(lVar1,lVar2,&local_30);
        uVar5 = local_30;
        goto LAB_0012089d;
      }
    }
  }
  uVar5 = 0;
LAB_0012089d:
  uVar4 = 0;
  uVar3 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4 + 5);
  if (param_2 != '\0') {
    uVar4 = FUN_0011e5a2(s_Add_to_AutoRun_queue_00187890);
  }
  UNRECOVERED_JUMPTABLE_00 =
       (code *)FUN_0011e7be(DAT_0018a9b0,uVar3,s_SetExtendedProperty_001851d0,2);
  if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
    if (param_1 != 0) {
                    /* WARNING: Could not recover jumptable at 0x0012090c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (*UNRECOVERED_JUMPTABLE_00)(param_1,uVar5,uVar4);
      return;
    }
                    /* WARNING: Could not recover jumptable at 0x00120920. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(uVar5,uVar4);
    return;
  }
  return;
}

