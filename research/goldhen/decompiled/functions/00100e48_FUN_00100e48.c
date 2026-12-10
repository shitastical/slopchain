// FUN_00100e48 @ 00100e48
// undefined FUN_00100e48()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00100e48(long param_1)

{
  undefined8 uVar1;
  long *plVar2;
  
  uVar1 = 0;
  plVar2 = _DAT_0019c758;
  if (param_1 != 0) {
    do {
      plVar2 = (long *)*plVar2;
      if (plVar2 == (long *)0x0) {
        return 0;
      }
    } while (param_1 != plVar2[4]);
    uVar1 = plVar2[2];
  }
  return uVar1;
}

