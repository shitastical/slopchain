// FUN_00129aca @ 00129aca
// undefined FUN_00129aca()


undefined8 FUN_00129aca(long param_1,ulong param_2)

{
  ulong uVar1;
  undefined8 uVar2;
  
  uVar1 = FUN_00129a94();
  uVar2 = 0;
  if (param_2 < uVar1) {
    uVar2 = *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x10) + param_2 * 8) + 8);
  }
  return uVar2;
}

