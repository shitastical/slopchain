// FUN_00123136 @ 00123136
// undefined FUN_00123136()


bool FUN_00123136(void)

{
  int iVar1;
  long lVar2;
  bool bVar3;
  
  lVar2 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._35_8_)();
  if (lVar2 != 0) {
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)(&DAT_001881e8,lVar2,4);
    if ((((iVar1 == 0) ||
         (iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                            (&DAT_001881ed,lVar2,4), iVar1 == 0)) ||
        (iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                           (&DAT_001881f2,lVar2,4), iVar1 == 0)) ||
       (((iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                            (&DAT_001881f7,lVar2,4), iVar1 == 0 ||
         (iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                            (&DAT_001881fc,lVar2,4), iVar1 == 0)) ||
        (iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                           (&DAT_00188201,lVar2,4), iVar1 == 0)))) {
      bVar3 = true;
    }
    else {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)(&DAT_00188206,lVar2,4);
      bVar3 = iVar1 == 0;
    }
    (*(code *)s__text__ZN12Game_Overlay23Update__0018a3a1._39_8_)(lVar2);
    return bVar3;
  }
  return false;
}

