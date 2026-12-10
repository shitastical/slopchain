// FUN_001214fc @ 001214fc
// undefined FUN_001214fc()


void FUN_001214fc(char param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 local_10;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._19_8_)
                    (&local_10,s_GoldHEN_FTP_KEF_00187ce9);
  if (iVar1 < 0) {
    DAT_0018aa49 = '\0';
    FUN_00121f44();
    if (param_1 != '\0') {
      FUN_001272e0(s_id_goldhen_toggle_ftp_00186bb4);
    }
  }
  else {
    uVar2 = 1;
    if (DAT_0018aa49 == '\0') {
      uVar2 = 0x10;
    }
    (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._11_8_)(local_10,uVar2);
  }
  return;
}

