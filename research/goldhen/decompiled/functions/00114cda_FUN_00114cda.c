// FUN_00114cda @ 00114cda
// undefined FUN_00114cda()


undefined8 FUN_00114cda(undefined8 param_1,undefined1 param_2)

{
  undefined8 uVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  undefined4 local_40 [16];
  
  if ((1 < *(int *)(s__text__ZN4Mono12Get_PropertyIPvE_00189d9d +
                   (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 3) - 1U)
     && (*(int *)(s__text__ZN4Mono12Get_PropertyIPvE_00189d9d +
                 (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 3) != 3)) {
    return 1;
  }
  puVar3 = (undefined4 *)&stack0x00000008;
  puVar4 = local_40;
  for (lVar2 = 0xe; lVar2 != 0; lVar2 = lVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  }
  puVar3 = local_40;
  puVar4 = (undefined4 *)&stack0x00000008;
  for (lVar2 = 0xe; lVar2 != 0; lVar2 = lVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + 1;
    puVar4 = puVar4 + 1;
  }
  uVar1 = FUN_00114c06(param_1,param_2);
  return uVar1;
}

