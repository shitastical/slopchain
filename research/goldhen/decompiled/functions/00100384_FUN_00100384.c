// FUN_00100384 @ 00100384
// undefined FUN_00100384()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long * FUN_00100384(long param_1)

{
  long *plVar1;
  long *plVar2;
  
  plVar1 = (long *)0x0;
  plVar2 = _DAT_0019c758;
  if (param_1 != 0) {
    do {
      plVar1 = (long *)*plVar2;
      if (plVar1 == (long *)0x0) {
        return (long *)0;
      }
      plVar2 = plVar1;
    } while (plVar1[4] != param_1);
  }
  return plVar1;
}

