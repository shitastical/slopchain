/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_130a72
 * address:    0x130a72
 * size:       176 bytes, 54 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_130a72 @ 00130a72
// undefined sub_130a72()


undefined4 sub_130a72(ulong *param_1,long param_2,ulong param_3,undefined4 param_4)

{
  ulong uVar1;
  int iVar2;
  
  if (param_2 == 0) {
    if (param_1 != (ulong *)0x0) {
      *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
    }
  }
  else if (param_3 < 0x16) {
    if (param_1 != (ulong *)0x0) {
      *(undefined4 *)((long)param_1 + 0x1c) = 8;
    }
  }
  else {
    iVar2 = sub_12bf4b(param_1,param_4);
    if (iVar2 != 0) {
      *param_1 = param_3;
      param_1[9] = (ulong)&LAB_0012ba2a;
      uVar1 = param_1[0xd];
      *(undefined4 *)(param_1 + 3) = 2;
      param_1[0xc] = (ulong)param_1;
      param_1[0xb] = 0;
      *(ulong *)(uVar1 + 0x88) = param_3;
      *(long *)(uVar1 + 0x80) = param_2;
      iVar2 = sub_12c58a(param_1,param_4);
      if (iVar2 == 0) {
        sub_12b92b(param_1,0);
        return 0;
      }
      return 1;
    }
  }
  return 0;
}

