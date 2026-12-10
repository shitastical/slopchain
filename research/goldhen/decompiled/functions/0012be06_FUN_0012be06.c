// FUN_0012be06 @ 0012be06
// undefined FUN_0012be06()


uint FUN_0012be06(uint *param_1)

{
  int iVar1;
  uint uVar2;
  
  uVar2 = 0;
  if (*(long *)(param_1 + 8) != 0) {
    iVar1 = (int)*(long *)(param_1 + 8);
    uVar2 = iVar1 - 1;
    uVar2 = uVar2 & iVar1 - (*param_1 & uVar2);
  }
  return uVar2;
}

