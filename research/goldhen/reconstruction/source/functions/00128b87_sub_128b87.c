/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128b87
 * address:    0x128b87
 * size:       369 bytes, 108 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128b87 @ 00128b87
// undefined sub_128b87()


void sub_128b87(byte *param_1,undefined8 param_2)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte *pbVar5;
  byte *pbVar6;
  byte *pbVar7;
  int iVar8;
  char cVar9;
  byte bVar10;
  uint uVar11;
  uint uVar12;
  ulong uVar13;
  
  sub_128b41(0,param_1,param_2);
  iVar8 = 1;
  while( true ) {
    pbVar7 = param_1;
    do {
      cVar9 = '\0';
      pbVar5 = pbVar7;
      do {
        cVar9 = cVar9 + '\x01';
        *pbVar5 = (&DAT_00183968)[*pbVar5];
        pbVar5 = pbVar5 + 4;
      } while (cVar9 != '\x04');
      pbVar7 = pbVar7 + 1;
    } while (param_1 + 4 != pbVar7);
    bVar4 = param_1[1];
    param_1[1] = param_1[5];
    param_1[5] = param_1[9];
    bVar1 = param_1[0xd];
    param_1[0xd] = bVar4;
    param_1[9] = bVar1;
    bVar4 = param_1[10];
    param_1[10] = param_1[2];
    param_1[2] = bVar4;
    bVar4 = param_1[0xe];
    param_1[0xe] = param_1[6];
    bVar1 = param_1[3];
    param_1[6] = bVar4;
    param_1[3] = param_1[0xf];
    param_1[0xf] = param_1[0xb];
    bVar4 = param_1[7];
    param_1[7] = bVar1;
    param_1[0xb] = bVar4;
    if (iVar8 == 0xe) break;
    pbVar7 = param_1 + 0x10;
    pbVar5 = param_1;
    do {
      uVar12 = (uint)*pbVar5;
      pbVar6 = pbVar5 + 4;
      bVar4 = pbVar5[1];
      bVar1 = pbVar5[2];
      uVar11 = (uint)pbVar5[3];
      bVar2 = *pbVar5 ^ bVar4;
      bVar3 = sub_128b78(bVar2);
      bVar10 = (byte)uVar11;
      bVar2 = bVar2 ^ (byte)(bVar1 ^ uVar11);
      pbVar6[-4] = bVar3 ^ (byte)uVar12 ^ bVar2;
      uVar13 = (ulong)(uVar12 ^ uVar11);
      bVar3 = sub_128b78(bVar4 ^ bVar1);
      pbVar6[-3] = bVar4 ^ bVar3 ^ bVar2;
      bVar4 = sub_128b78((bVar1 ^ uVar11) & 0xff);
      pbVar6[-2] = bVar1 ^ bVar4 ^ bVar2;
      bVar4 = sub_128b78(uVar13 & 0xff);
      pbVar6[-1] = bVar10 ^ bVar4 ^ bVar2;
      pbVar5 = pbVar6;
    } while (pbVar7 != pbVar6);
    sub_128b41(iVar8,param_1,param_2);
    iVar8 = iVar8 + 1;
  }
  sub_128b41(0xe,param_1,param_2);
  return;
}

