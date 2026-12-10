// FUN_00121578 @ 00121578
// undefined FUN_00121578()


void FUN_00121578(char param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 local_10;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._19_8_)
                    (&local_10,s_GoldHEN_BinLoader_KEF_00187cf9);
  if (iVar1 < 0) {
    DAT_0018aa48 = '\0';
    FUN_00121f44();
    if (param_1 != '\0') {
      FUN_001272e0(s_id_goldhen_toggle_binloader_00186bca);
    }
  }
  else {
    uVar2 = 1;
    if (DAT_0018aa48 == '\0') {
      uVar2 = 0x10;
    }
    (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._11_8_)(local_10,uVar2);
  }
  return;
}

