// FUN_0011b0f6 @ 0011b0f6
// undefined FUN_0011b0f6()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0011b0f6(void)

{
  uint uVar1;
  undefined8 uVar2;
  
  register0x00000000 = FUN_0011bfa7();
  FUN_0011afdc();
  uVar1 = FUN_0012779d();
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4c] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4d] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4e] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4f] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318._72_4_ =
       (uint)((uVar1 >> 0x10 & 0xfffffffd) != 0x505) * 8 + 0x58;
  if (s__text__ZN12Game_Overlay16Update__0018a375._27_8_ != 0) {
    uVar2 = FUN_0011c085(0x40);
    FUN_00118ef4(uVar2,1);
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318._80_8_ = uVar2;
    FUN_00118dd0(uVar2,s__text__ZN12Game_Overlay16Update__0018a375._27_8_,FUN_0011b064);
    return;
  }
  return;
}

