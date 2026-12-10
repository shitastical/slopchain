// FUN_0011f61a @ 0011f61a
// undefined FUN_0011f61a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0011f61a(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  
  puVar2 = DAT_0018aa08;
  while (puVar2 != (undefined8 *)0x0) {
    puVar1 = (undefined8 *)*puVar2;
    if ((long *)puVar2[2] != (long *)0x0) {
      if (*(long *)puVar2[2] != 0) {
        (*ram0x0018a690)();
      }
      if (puVar2[2] != 0) {
        FUN_0011c095();
      }
    }
    FUN_0011c095(puVar2);
    puVar2 = puVar1;
  }
  DAT_0018aa08 = (undefined8 *)0x0;
  DAT_0018aa10 = 0;
  return param_3;
}

