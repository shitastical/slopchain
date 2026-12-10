// FUN_0012bcfb @ 0012bcfb
// undefined FUN_0012bcfb()


undefined1  [16]
FUN_0012bcfb(long param_1,long param_2,undefined8 param_3,undefined8 param_4,undefined8 param_5,
            ulong param_6)

{
  int iVar1;
  long lVar2;
  undefined1 auVar3 [16];
  
  lVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)
                    (*(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70));
  param_2 = param_2 + *(long *)(*(long *)(param_1 + 0x68) + 0x78);
  if (-1 < param_2) {
    if (param_2 != lVar2) {
      iVar1 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)
                        (*(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70),param_2,0);
      if (iVar1 != 0) goto LAB_0012bd64;
    }
                    /* WARNING: Could not recover jumptable at 0x0012bd5e. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    auVar3 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._35_8_)
                       (param_3,1,param_4,*(undefined8 *)(*(long *)(param_1 + 0x68) + 0x70),param_6)
    ;
    return auVar3;
  }
LAB_0012bd64:
  *(undefined4 *)(param_1 + 0x1c) = 0x16;
  auVar3._8_8_ = 0;
  auVar3._0_8_ = param_6;
  return auVar3 << 0x40;
}

