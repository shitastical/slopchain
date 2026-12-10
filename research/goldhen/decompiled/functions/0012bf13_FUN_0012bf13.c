// FUN_0012bf13 @ 0012bf13
// undefined FUN_0012bf13()


void FUN_0012bf13(long param_1,long param_2)

{
  long lVar1;
  long lVar2;
  
  lVar1 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(param_2 + 1,1);
  if (lVar1 != 0) {
    for (lVar2 = 0; (lVar2 != param_2 && (*(char *)(param_1 + lVar2) != '\0')); lVar2 = lVar2 + 1) {
      *(char *)(lVar1 + lVar2) = *(char *)(param_1 + lVar2);
    }
  }
  return;
}

