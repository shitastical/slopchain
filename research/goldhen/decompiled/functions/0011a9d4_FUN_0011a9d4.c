// FUN_0011a9d4 @ 0011a9d4
// undefined FUN_0011a9d4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_0011a9d4(undefined8 param_1,char param_2,undefined8 param_3)

{
  char cVar1;
  
  cVar1 = FUN_0011a93a();
  if (cVar1 != '\0') {
    if (s__text__ZN4Mono12Set_PropertyIN5L_0018a318._32_4_ != 0) {
      FUN_0011a958(s__text__ZN4Mono12Set_PropertyIN5L_0018a318._40_8_);
    }
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318._40_8_ =
         (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(param_1);
    FUN_0011a7dc(s__text__ZN4Mono12Set_PropertyIN5L_0018a318 + 0x10);
    if (param_2 == '\0') {
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318._20_4_ =
           s__text__ZN4Mono12Set_PropertyIN5L_0018a318._20_4_ + 1;
    }
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318._24_8_ = (*ram0x0018a7d0)();
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x20] = '\x01';
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x21] = '\0';
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x22] = '\0';
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x23] = '\0';
  }
  return param_3;
}

