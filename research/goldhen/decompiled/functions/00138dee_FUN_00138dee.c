// FUN_00138dee @ 00138dee
// undefined FUN_00138dee()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00138dee(long *param_1,undefined8 param_2)

{
  long *plVar1;
  undefined8 uVar2;
  code *pcVar3;
  long lVar4;
  long *local_20;
  
  if (param_1[1] == 0) {
    return 0;
  }
  if ((param_1[2] != 0) && (*param_1 != 0)) {
    local_20 = (long *)FUN_0011e56c();
    uVar2 = FUN_0011e5a2(param_2);
    lVar4 = param_1[2];
    pcVar3 = (code *)FUN_0011e7be(DAT_0018a980,param_1[1],s_GetValue_0018701e,2);
    if (pcVar3 != (code *)0x0) {
      if (lVar4 == 0) {
        (*pcVar3)(uVar2,&local_20);
      }
      else {
        (*pcVar3)(lVar4,uVar2);
      }
    }
    plVar1 = local_20;
    if ((((local_20 != (long *)0x0) && ((long *)*local_20 != (long *)0x0)) &&
        (lVar4 = *(long *)*local_20, lVar4 != 0)) &&
       (((lVar4 = (*ram0x0018a4a0)(lVar4,s_Metadata_00185789 + 4), lVar4 != 0 &&
         (lVar4 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._33_8_)(lVar4), lVar4 != 0))
        && (pcVar3 = (code *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._34_8_)
                                       (DAT_0018a9d0,lVar4), pcVar3 != (code *)0x0)))) {
      uVar2 = (*pcVar3)(plVar1);
      return uVar2;
    }
  }
  return 0;
}

