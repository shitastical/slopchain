// FUN_0011bd1f @ 0011bd1f
// undefined FUN_0011bd1f()


undefined8 FUN_0011bd1f(long param_1,undefined8 param_2,undefined8 param_3)

{
  long lVar1;
  int iVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  
  do {
    iVar2 = FUN_0011bca6(param_1,param_2);
    uVar3 = s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_;
    if (iVar2 != -2) {
      lVar5 = (long)iVar2 * 0x18;
      *(undefined8 *)(*(long *)(param_1 + 8) + 0x10 + lVar5) = param_3;
      uVar4 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
      lVar1 = *(long *)(param_1 + 8);
      uVar3 = (*(code *)uVar3)(uVar4);
      *(undefined8 *)(lVar1 + lVar5) = uVar3;
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)
                (*(undefined8 *)(*(long *)(param_1 + 8) + lVar5),param_2);
      *(undefined4 *)(*(long *)(param_1 + 8) + 8 + lVar5) = 1;
      *(int *)(param_1 + 4) = *(int *)(param_1 + 4) + 1;
      return 0;
    }
    uVar3 = FUN_0011bdaf(param_1);
  } while ((int)uVar3 != -1);
  return uVar3;
}

