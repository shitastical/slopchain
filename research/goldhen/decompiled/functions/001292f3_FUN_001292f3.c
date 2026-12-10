// FUN_001292f3 @ 001292f3
// undefined FUN_001292f3()


undefined1  [16] FUN_001292f3(void)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 in_RCX;
  undefined1 auVar3 [16];
  
  lVar1 = FUN_001292ba();
  uVar2 = 0;
  if (lVar1 != 0) {
    if (*(int *)(lVar1 + 0x20) == 2) {
      uVar2 = *(undefined8 *)(lVar1 + 0x10);
    }
    else {
      uVar2 = 0;
    }
  }
  auVar3._8_8_ = in_RCX;
  auVar3._0_8_ = uVar2;
  return auVar3;
}

