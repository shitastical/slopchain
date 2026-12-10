// FUN_0011aed8 @ 0011aed8
// undefined FUN_0011aed8()


undefined8 FUN_0011aed8(undefined8 param_1)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined1 auStack_28 [10];
  undefined1 local_1e [14];
  
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)(&DAT_00185a37,param_1,4);
  if (iVar1 != 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(auStack_28,param_1);
    FUN_0011b2dd(auStack_28);
    lVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(local_1e);
    if (lVar2 != 0) {
      uVar3 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(6);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(uVar3,local_1e);
      return uVar3;
    }
  }
  return 0;
}

