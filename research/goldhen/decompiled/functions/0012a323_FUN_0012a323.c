// FUN_0012a323 @ 0012a323
// undefined FUN_0012a323()


undefined1  [16]
FUN_0012a323(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  int iVar2;
  long lVar3;
  undefined8 *puVar4;
  long lVar5;
  long lVar6;
  undefined1 auVar7 [16];
  
  lVar3 = FUN_00129a94();
  lVar6 = 0;
  do {
    if (lVar3 == lVar6) {
      lVar3 = 0;
LAB_0012a3be:
      auVar7._8_8_ = param_4;
      auVar7._0_8_ = lVar3;
      return auVar7;
    }
    puVar4 = (undefined8 *)FUN_00129aab(param_1,lVar6);
    lVar1 = puVar4[1];
    lVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
    if (lVar1 == lVar5) {
      iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                        (*puVar4,param_2,puVar4[1]);
      if (iVar2 == 0) {
        puVar4 = (undefined8 *)FUN_00129aca(param_1,lVar6);
        lVar3 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(puVar4[1] + 1);
        (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(lVar3,*puVar4,puVar4[1]);
        *(undefined1 *)(lVar3 + puVar4[1]) = 0;
        goto LAB_0012a3be;
      }
    }
    lVar6 = lVar6 + 1;
  } while( true );
}

