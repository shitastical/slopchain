// FUN_00135123 @ 00135123
// undefined FUN_00135123()


undefined8 FUN_00135123(long param_1,undefined8 param_2,long param_3)

{
  undefined8 uVar1;
  
  if (param_1 != 0) {
    if (((*(long *)(param_1 + 0x68) != 0) && (param_3 != 0)) && (*(long *)(param_1 + 0x48) != 0)) {
      uVar1 = FUN_00134c41();
      return uVar1;
    }
    *(undefined4 *)(param_1 + 0x1c) = 0x18;
  }
  return 0;
}

