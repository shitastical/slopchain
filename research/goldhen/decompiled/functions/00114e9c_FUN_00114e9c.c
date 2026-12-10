// FUN_00114e9c @ 00114e9c
// undefined FUN_00114e9c()


undefined8 FUN_00114e9c(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char cVar3;
  undefined8 *puVar4;
  
  if (s__text__ZN10LinkedListI9CheatItem_00189d73._21_8_ != 0x400000) {
    return 1;
  }
  if (param_1 != 0) {
    if (*(undefined8 **)
         (s__text__ZN4Mono16Get_Static_Field_00189e06 +
         (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22) !=
        (undefined8 *)0x0) {
      cVar3 = '\0';
      for (puVar4 = (undefined8 *)
                    **(undefined8 **)
                      (s__text__ZN4Mono16Get_Static_Field_00189e06 +
                      (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22);
          puVar4 != (undefined8 *)0x0; puVar4 = (undefined8 *)*puVar4) {
        iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(puVar4[2],param_1);
        if (iVar1 == 0) break;
        cVar3 = cVar3 + '\x01';
      }
      uVar2 = FUN_00114e4e(cVar3);
      return uVar2;
    }
  }
  return 1;
}

