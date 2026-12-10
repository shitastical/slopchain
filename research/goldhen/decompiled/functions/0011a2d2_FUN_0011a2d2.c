// FUN_0011a2d2 @ 0011a2d2
// undefined FUN_0011a2d2()


ulong FUN_0011a2d2(long *param_1)

{
  uint uVar1;
  long lVar2;
  ulong uVar3;
  
  uVar1 = DAT_001858cc;
  if (DAT_0018aa7c - 2U < 4) {
    uVar1 = *(uint *)(&DAT_00182da8 + (ulong)(DAT_0018aa7c - 2U) * 4);
  }
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar2 = *(long *)*param_1, lVar2 != 0)) {
    uVar3 = FUN_0013855f(lVar2,param_1,s_Scanlines_Opacity_00187ee5 + 10);
    return uVar3;
  }
  return (ulong)uVar1;
}

