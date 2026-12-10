// FUN_001384c3 @ 001384c3
// undefined FUN_001384c3()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_001384c3(long param_1,long param_2,undefined8 param_3)

{
  long lVar1;
  undefined8 local_10;
  
  if (param_1 == 0) {
    return 0;
  }
  if ((param_2 != 0) &&
     (lVar1 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(param_1,param_3),
     lVar1 != 0)) {
    (*ram0x0018a408)(param_2,lVar1,&local_10);
    return local_10;
  }
  return 0;
}

