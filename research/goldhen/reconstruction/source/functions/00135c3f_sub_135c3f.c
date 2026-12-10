/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135c3f
 * address:    0x135c3f
 * size:       166 bytes, 61 instructions, 17 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135c3f @ 00135c3f
// undefined sub_135c3f()


ulong sub_135c3f(long param_1,undefined4 param_2,int *param_3)

{
  int iVar1;
  ulong uVar2;
  uint uVar3;
  int iVar4;
  undefined1 auStack_98 [28];
  int local_7c;
  
  if (param_1 == 0) {
    if (param_3 != (int *)0x0) {
      *param_3 = 0x18;
    }
  }
  else {
    sub_1309e2(auStack_98);
    uVar2 = sub_130b22(auStack_98,param_1,param_2,0,0);
    if ((int)uVar2 != 0) {
      iVar1 = sub_135a9a(auStack_98,param_2);
      iVar4 = local_7c;
      if (iVar1 != 0) {
        iVar4 = 0;
      }
      uVar3 = (uint)(iVar1 != 0);
      uVar2 = sub_12b92b(auStack_98,uVar3);
      if ((int)uVar2 == 0) {
        if (iVar4 == 0) {
          iVar4 = local_7c;
        }
      }
      else {
        uVar2 = (ulong)uVar3;
      }
      if (param_3 == (int *)0x0) {
        return uVar2;
      }
      *param_3 = iVar4;
      return uVar2;
    }
    if (param_3 != (int *)0x0) {
      *param_3 = local_7c;
      return uVar2;
    }
  }
  return 0;
}

