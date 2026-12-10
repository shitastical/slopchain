// FUN_0011bdaf @ 0011bdaf
// undefined FUN_0011bdaf()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0011bdaf(int *param_1)

{
  int iVar1;
  undefined8 *puVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  int iVar6;
  
  lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)((long)(*param_1 * 2),0x18);
  uVar4 = 0xffffffff;
  if (lVar3 != 0) {
    iVar1 = *param_1;
    param_1[1] = 0;
    puVar2 = *(undefined8 **)(param_1 + 2);
    *(long *)(param_1 + 2) = lVar3;
    *param_1 = iVar1 * 2;
    puVar5 = puVar2;
    for (iVar6 = 0; iVar6 < iVar1; iVar6 = iVar6 + 1) {
      if ((*(int *)(puVar5 + 1) != 0) &&
         (uVar4 = FUN_0011bd1f(param_1,*puVar5,puVar5[2]), (int)uVar4 != 0)) {
        return uVar4;
      }
      puVar5 = puVar5 + 3;
    }
    (*ram0x0018a690)(puVar2);
    uVar4 = 0;
  }
  return uVar4;
}

