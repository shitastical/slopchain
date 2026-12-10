/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12d58e
 * address:    0x12d58e
 * size:       221 bytes, 75 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12d58e @ 0012d58e
// undefined sub_12d58e()


int sub_12d58e(ulong param_1,byte *param_2,ulong param_3)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  ulong uVar11;
  ulong uVar12;
  
  uVar12 = param_1 >> 0x10;
  iVar8 = 1;
  if (param_2 != (byte *)0x0) {
    param_1 = param_1 & 0xffff;
    uVar11 = param_3 % 0x15b0;
    while (param_3 != 0) {
      for (iVar8 = 0; iVar8 + 7 < uVar11; iVar8 = iVar8 + 8) {
        iVar10 = (uint)*param_2 + (int)param_1;
        iVar5 = (uint)param_2[1] + iVar10;
        iVar2 = (uint)param_2[2] + iVar5;
        iVar6 = (uint)param_2[3] + iVar2;
        iVar3 = (uint)param_2[4] + iVar6;
        iVar7 = (uint)param_2[5] + iVar3;
        iVar4 = (uint)param_2[6] + iVar7;
        uVar9 = (uint)param_2[7] + iVar4;
        param_1 = (ulong)uVar9;
        uVar12 = (ulong)(iVar10 + iVar5 + (int)uVar12 + iVar2 + iVar6 + iVar3 + iVar7 + iVar4 +
                        uVar9);
        param_2 = param_2 + 8;
      }
      iVar2 = (int)param_2;
      while( true ) {
        if (uVar11 <= (uint)((iVar8 - iVar2) + (int)param_2)) break;
        bVar1 = *param_2;
        param_2 = param_2 + 1;
        uVar9 = (int)param_1 + (uint)bVar1;
        param_1 = (ulong)uVar9;
        uVar12 = (ulong)((int)uVar12 + uVar9);
      }
      param_1 = param_1 % 0xfff1;
      uVar12 = (uVar12 & 0xffffffff) % 0xfff1;
      param_3 = param_3 - uVar11;
      uVar11 = 0x15b0;
    }
    iVar8 = (int)uVar12 * 0x10000 + (int)param_1;
  }
  return iVar8;
}

