// FUN_00121624 @ 00121624
// undefined FUN_00121624()


undefined8 FUN_00121624(void)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 in_RCX;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._27_8_)
                    (&DAT_0018aa28,s_GoldHEN_KEF_00187d0f,0x120,0,0);
  if (iVar1 < 0) {
    iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._19_8_)
                      (&DAT_0018aa28,s_GoldHEN_KEF_00187d0f);
    if (iVar1 < 0) {
      return in_RCX;
    }
  }
  if (DAT_0018aa49 != '\0') {
    FUN_001214fc(0);
  }
  if (DAT_0018aa48 != '\0') {
    FUN_00121578(0);
  }
  FUN_0011b257(DAT_0018aa4a);
  uVar2 = FUN_0011b3fd(DAT_0018aaa6);
  return uVar2;
}

