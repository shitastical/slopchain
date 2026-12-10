// FUN_0010207b @ 0010207b
// undefined FUN_0010207b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0010207b(long *param_1)

{
  undefined8 uVar1;
  long lVar2;
  
  uVar1 = 1;
  if (param_1 != (long *)0x0) {
    if (*param_1 != 0) {
      lVar2 = FUN_00105512(*param_1,0);
      if (lVar2 == 0) {
        (*_DAT_0019c968)(*param_1 + 10,0,6);
      }
      else {
        (*_DAT_0019c970)(*param_1 + 10,lVar2,6);
      }
      uVar1 = 0;
    }
    return uVar1;
  }
  return uVar1;
}

