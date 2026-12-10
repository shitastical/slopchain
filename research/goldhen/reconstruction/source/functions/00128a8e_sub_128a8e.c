/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128a8e
 * address:    0x128a8e
 * size:       179 bytes, 50 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128a8e @ 00128a8e
// undefined sub_128a8e()


void sub_128a8e(byte *param_1,long param_2)

{
  byte bVar1;
  long lVar2;
  byte bVar3;
  ulong uVar4;
  byte bVar5;
  uint uVar6;
  byte bVar7;
  
  lVar2 = 0;
  do {
    param_1[lVar2] = *(byte *)(param_2 + lVar2);
    param_1[lVar2 + 1] = *(byte *)(param_2 + 1 + lVar2);
    param_1[lVar2 + 2] = *(byte *)(param_2 + 2 + lVar2);
    param_1[lVar2 + 3] = *(byte *)(param_2 + 3 + lVar2);
    lVar2 = lVar2 + 4;
  } while (lVar2 != 0x20);
  uVar6 = 8;
  do {
    bVar7 = param_1[0x1c];
    bVar3 = param_1[0x1d];
    bVar5 = param_1[0x1e];
    bVar1 = param_1[0x1f];
    if ((uVar6 & 7) == 0) {
      uVar4 = (ulong)bVar3;
      bVar3 = (&DAT_00183968)[bVar5];
      bVar5 = (&DAT_00183968)[bVar1];
      bVar1 = (&DAT_00183968)[bVar7];
      bVar7 = (&DAT_00183968)[uVar4] ^ (&DAT_00183848)[uVar6 >> 3];
    }
    else if ((uVar6 & 7) == 4) {
      bVar7 = (&DAT_00183968)[bVar7];
      bVar3 = (&DAT_00183968)[bVar3];
      bVar5 = (&DAT_00183968)[bVar5];
      bVar1 = (&DAT_00183968)[bVar1];
    }
    uVar6 = uVar6 + 1;
    param_1[0x20] = bVar7 ^ *param_1;
    param_1[0x21] = bVar3 ^ param_1[1];
    param_1[0x22] = bVar5 ^ param_1[2];
    param_1[0x23] = bVar1 ^ param_1[3];
    param_1 = param_1 + 4;
  } while (uVar6 != 0x3c);
  return;
}

