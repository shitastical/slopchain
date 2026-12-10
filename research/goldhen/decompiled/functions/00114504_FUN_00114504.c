// FUN_00114504 @ 00114504
// undefined FUN_00114504()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_00114504(undefined8 param_1)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined4 uVar4;
  ulong uVar5;
  ulong local_30;
  
  uVar4 = 0xffffffff;
  FUN_0011b22d(0,&local_30);
  if (local_30 != 0) {
    lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(local_30 * 0x34);
    FUN_0011b22d(lVar2,&local_30);
    lVar3 = lVar2;
    for (uVar5 = 0; uVar5 < local_30; uVar5 = uVar5 + 1) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(lVar3,param_1);
      if (iVar1 == 0) {
        uVar4 = *(undefined4 *)(lVar3 + 0x20);
        goto LAB_0011457f;
      }
      lVar3 = lVar3 + 0x34;
    }
    uVar4 = 0xffffffff;
LAB_0011457f:
    (*ram0x0018a690)(lVar2);
  }
  return uVar4;
}

