// FUN_00129c0d @ 00129c0d
// undefined FUN_00129c0d()


undefined1  [16] FUN_00129c0d(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  undefined1 auVar2 [16];
  
  lVar1 = 0;
  if (param_1 != 0) {
    lVar1 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)
                      (*(long *)(param_1 + 8) + 1,1);
    FUN_00129be9(param_1,lVar1,*(undefined8 *)(param_1 + 8));
    *(undefined1 *)(lVar1 + *(long *)(param_1 + 8)) = 0;
  }
  auVar2._8_8_ = param_4;
  auVar2._0_8_ = lVar1;
  return auVar2;
}

