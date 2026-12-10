/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130d90
 * address:    0x130d90
 * size:       241 bytes, 76 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130d90 @ 00130d90
// undefined sub_130d90()


undefined4 sub_130d90(ulong *param_1,long param_2,ulong param_3,undefined4 param_4)

{
  ulong uVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  
  if (param_1 != (ulong *)0x0) {
    if (param_2 == 0) {
      if (param_1 != (ulong *)0x0) {
        *(undefined4 *)((long)param_1 + 0x1c) = 0x11;
      }
    }
    else {
      lVar3 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)(param_2);
      if (param_3 == 0) {
        iVar2 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._27_8_)(param_2,0,2);
        if (iVar2 != 0) {
          *(undefined4 *)((long)param_1 + 0x1c) = 0x16;
          return 0;
        }
        lVar4 = (*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._43_8_)(param_2);
        param_3 = lVar4 - lVar3;
        if (param_3 < 0x16) {
          *(undefined4 *)((long)param_1 + 0x1c) = 8;
          return 0;
        }
      }
      iVar2 = sub_12bf4b(param_1,param_4);
      if (iVar2 != 0) {
        *(undefined4 *)(param_1 + 3) = 5;
        param_1[9] = (ulong)sub_12ba68;
        uVar1 = param_1[0xd];
        param_1[0xc] = (ulong)param_1;
        *(long *)(uVar1 + 0x70) = param_2;
        *param_1 = param_3;
        *(long *)(uVar1 + 0x78) = lVar3;
        iVar2 = sub_12c58a(param_1,param_4);
        if (iVar2 != 0) {
          return 1;
        }
        sub_12b92b(param_1,0);
        return 0;
      }
    }
  }
  return 0;
}

