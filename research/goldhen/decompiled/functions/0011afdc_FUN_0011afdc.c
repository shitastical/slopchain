// FUN_0011afdc @ 0011afdc
// undefined FUN_0011afdc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0011afdc(void)

{
  long lVar1;
  long lVar2;
  long lVar3;
  int local_24;
  long local_20 [2];
  
  local_20[0] = 0;
  local_24 = 0;
  FUN_0011b318(local_20,&local_24);
  for (lVar3 = 0; (int)lVar3 < local_24; lVar3 = lVar3 + 1) {
    lVar2 = lVar3 * 0x10;
    lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(local_20[0] + lVar2);
    if (lVar1 != 0) {
      lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                        (local_20[0] + lVar2 + 10);
      if (lVar1 != 0) {
        FUN_0011bd1f(ram0x0018a370,local_20[0] + lVar2,local_20[0] + lVar2 + 10);
      }
    }
  }
  return;
}

