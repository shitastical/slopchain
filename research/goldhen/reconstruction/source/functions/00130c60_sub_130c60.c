/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130c60
 * address:    0x130c60
 * size:       304 bytes, 91 instructions, 21 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130c60 @ 00130c60
// undefined sub_130c60()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4
sub_130c60(ulong *param_1,long param_2,undefined4 param_3,undefined8 param_4,ulong param_5)

{
  ulong uVar1;
  int iVar2;
  long lVar3;
  
  if ((param_1 == (ulong *)0x0) || (param_2 == 0)) {
    if (param_1 == (ulong *)0x0) {
      return 0;
    }
  }
  else if (0x14 < param_5 - 1) {
    lVar3 = (*ram0x0018a580)(param_2,&DAT_00188e8a);
    if (lVar3 == 0) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x11;
      return 0;
    }
    if (param_5 == 0) {
      iVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(lVar3,0,2);
      if (iVar2 != 0) {
        (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)();
        *(undefined4 *)((long)param_1 + 0x1c) = 0x16;
        return 0;
      }
      param_5 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)(lVar3);
    }
    if (param_5 < 0x16) {
      (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
      *(undefined4 *)((long)param_1 + 0x1c) = 8;
      return 0;
    }
    iVar2 = sub_12bf4b(param_1,param_3);
    if (iVar2 == 0) {
      (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
      return 0;
    }
    *(undefined4 *)(param_1 + 3) = 4;
    param_1[9] = (ulong)sub_12ba68;
    uVar1 = param_1[0xd];
    param_1[0xc] = (ulong)param_1;
    *(long *)(uVar1 + 0x70) = lVar3;
    *param_1 = param_5;
    *(undefined8 *)(uVar1 + 0x78) = param_4;
    iVar2 = sub_12c58a(param_1,param_3);
    if (iVar2 != 0) {
      return 1;
    }
    sub_12b92b(param_1,0);
    return 0;
  }
  *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
  return 0;
}

