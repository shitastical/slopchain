// FUN_0012c031 @ 0012c031
// undefined FUN_0012c031()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0012c031(undefined8 param_1)

{
  undefined1 *puVar1;
  undefined1 local_219;
  char local_218 [512];
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_219,0,0x201);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(&local_219,param_1,0x200);
  puVar1 = &local_219;
  while( true ) {
    if (puVar1[1] == '\0') break;
    if (puVar1[1] == '/') {
      puVar1[1] = 0;
      (*ram0x0018a8d0)(&local_219,0x1ff);
      puVar1[1] = 0x2f;
    }
    puVar1 = puVar1 + 1;
  }
  (*ram0x0018a8d0)(&local_219,0x1ff);
  return;
}

