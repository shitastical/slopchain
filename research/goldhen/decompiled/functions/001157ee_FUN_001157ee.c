// FUN_001157ee @ 001157ee
// undefined FUN_001157ee()


char FUN_001157ee(void)

{
  char cVar1;
  
  cVar1 = '\0';
  if ((s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] == '\0') &&
     (1 < (byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32])) {
    if (s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] == '\0') {
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32];
    }
    s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] =
         s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] + -1;
    FUN_00114d8a();
    cVar1 = DAT_0018aa64;
    if (DAT_0018aa64 == '\0') {
      cVar1 = '\x01';
    }
    else {
      FUN_001157c4();
    }
  }
  return cVar1;
}

