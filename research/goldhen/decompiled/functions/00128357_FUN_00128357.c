// FUN_00128357 @ 00128357
// undefined FUN_00128357()


undefined1  [16] FUN_00128357(long param_1,undefined8 param_2,ulong param_3)

{
  undefined1 auVar1 [16];
  undefined8 in_RAX;
  long lVar2;
  undefined1 auVar3 [16];
  
  if (param_1 != 0) {
    lVar2 = FUN_00127e37(param_1,s_CERTIFICATE_VERIFY_FAILED_00188d78);
    auVar3._1_7_ = (undefined7)((ulong)lVar2 >> 8);
    auVar3[0] = lVar2 != 0;
    auVar3._8_8_ = in_RAX;
    return auVar3;
  }
  auVar1._8_8_ = 0;
  auVar1._0_8_ = param_3;
  return auVar1 << 0x40;
}

