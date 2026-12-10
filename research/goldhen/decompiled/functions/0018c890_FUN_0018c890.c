// FUN_0018c890 @ 0018c890
// undefined FUN_0018c890()


undefined1  [16] FUN_0018c890(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined4 *puVar1;
  bool in_CF;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  
  syscall();
  if (in_CF) {
    puVar1 = (undefined4 *)(*(code *)0x884402c08348094b)();
    *puVar1 = 0x17a;
    auVar3._8_8_ = 0xffffffffffffffff;
    auVar3._0_8_ = 0xffffffffffffffff;
    return auVar3;
  }
  auVar2._8_8_ = param_3;
  auVar2._0_8_ = 0x17a;
  return auVar2;
}

