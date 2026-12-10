// FUN_00138475 @ 00138475
// undefined FUN_00138475()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_00138475(long *param_1)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 local_10;
  
  if (param_1 != (long *)0x0) {
    uVar2 = 0;
    if (((long *)*param_1 != (long *)0x0) && (lVar1 = *(long *)*param_1, uVar2 = 0, lVar1 != 0)) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(lVar1);
      uVar2 = 0;
      if (lVar1 != 0) {
        (*ram0x0018a408)(param_1,lVar1,&local_10);
        uVar2 = local_10;
      }
    }
    return uVar2;
  }
  return 0;
}

