// FUN_0012d740 @ 0012d740
// undefined FUN_0012d740()


undefined8 FUN_0012d740(long param_1)

{
  if (param_1 != 0) {
    if (*(long *)(param_1 + 0x38) != 0) {
      (**(code **)(param_1 + 0x48))(*(undefined8 *)(param_1 + 0x50));
      *(undefined8 *)(param_1 + 0x38) = 0;
    }
    return 0;
  }
  return 0xfffffffe;
}

