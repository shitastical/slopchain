// FUN_001033f2 @ 001033f2
// undefined FUN_001033f2()


undefined1  [16]
FUN_001033f2(undefined8 param_1,undefined4 param_2,long *param_3,undefined8 param_4,
            undefined4 param_5,undefined8 param_6)

{
  long lVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  
  if (param_3 != (long *)0x0) {
    lVar1 = FUN_00113e99(param_5);
    uVar2 = 0xffffffff;
    if (lVar1 != 0) {
      FUN_00105c09(param_2,param_4,0,param_1);
      FUN_0010586a(param_2,lVar1,param_5,param_1);
      *param_3 = lVar1;
      uVar2 = 0;
    }
    auVar3._8_8_ = param_6;
    auVar3._0_8_ = uVar2;
    return auVar3;
  }
  return ZEXT816(0xffffffff);
}

