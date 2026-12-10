// FUN_0011ab06 @ 0011ab06
// undefined FUN_0011ab06()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] FUN_0011ab06(int param_1)

{
  ulong uVar1;
  undefined8 in_RAX;
  undefined1 auVar2 [16];
  
  auVar2._0_8_ = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(9);
  uVar1 = (long)param_1 % 0xe10;
  (*ram0x0018a668)(auVar2._0_8_,9,s__02d__02d__02d_00185920,(long)param_1 / 0xe10 & 0xffffffff,
                   (long)((ulong)(uint)((int)uVar1 >> 0x1f) << 0x20 | uVar1 & 0xffffffff) / 0x3c &
                   0xffffffff,(long)param_1 % 0x3c & 0xffffffff);
  auVar2._8_8_ = in_RAX;
  return auVar2;
}

