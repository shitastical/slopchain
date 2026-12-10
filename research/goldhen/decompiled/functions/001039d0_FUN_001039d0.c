// FUN_001039d0 @ 001039d0
// undefined FUN_001039d0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001039d0(int param_1)

{
  long *plVar1;
  
  plVar1 = (long *)*_DAT_0019c788;
  do {
    if ((int)plVar1[0x16] == param_1) {
      return;
    }
    plVar1 = (long *)*plVar1;
  } while (plVar1 != (long *)0x0);
  return;
}

