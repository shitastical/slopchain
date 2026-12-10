/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135b8f
 * address:    0x135b8f
 * size:       176 bytes, 65 instructions, 18 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135b8f @ 00135b8f
// undefined sub_135b8f()


ulong sub_135b8f(long param_1,long param_2,undefined4 param_3,int *param_4)

{
  int iVar1;
  ulong uVar2;
  uint uVar3;
  int iVar4;
  undefined1 auStack_98 [28];
  int local_7c;
  
  if ((param_1 == 0) || (param_2 == 0)) {
    if (param_4 != (int *)0x0) {
      *param_4 = 0x18;
    }
  }
  else {
    sub_1309e2(auStack_98);
    uVar2 = sub_130a72(auStack_98,param_1,param_2,param_3);
    if ((int)uVar2 != 0) {
      iVar1 = sub_135a9a(auStack_98,param_3);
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
      if (param_4 == (int *)0x0) {
        return uVar2;
      }
      *param_4 = iVar4;
      return uVar2;
    }
    if (param_4 != (int *)0x0) {
      *param_4 = local_7c;
      return uVar2;
    }
  }
  return 0;
}

