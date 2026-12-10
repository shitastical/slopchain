// FUN_0012a48c @ 0012a48c
// undefined FUN_0012a48c()


undefined8
FUN_0012a48c(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5)

{
  undefined8 uVar1;
  undefined1 auVar2 [16];
  
  auVar2 = FUN_00129aea(param_1,param_2,0);
  if (auVar2._0_8_ != 0) {
    uVar1 = FUN_0012a2e6(*(undefined8 *)(auVar2._0_8_ + 8),param_2,auVar2._8_8_,param_5);
    return uVar1;
  }
  return 0;
}

