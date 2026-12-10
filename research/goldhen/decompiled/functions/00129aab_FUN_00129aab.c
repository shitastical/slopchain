// FUN_00129aab @ 00129aab
// undefined FUN_00129aab()


undefined8 FUN_00129aab(long param_1,ulong param_2)

{
  ulong uVar1;
  undefined8 uVar2;
  
  uVar1 = FUN_00129a94();
  uVar2 = 0;
  if (param_2 < uVar1) {
    uVar2 = **(undefined8 **)(*(long *)(param_1 + 0x10) + param_2 * 8);
  }
  return uVar2;
}

