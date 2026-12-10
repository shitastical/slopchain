/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128cf8
 * address:    0x128cf8
 * size:       558 bytes, 164 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128cf8 @ 00128cf8
// undefined sub_128cf8()


void sub_128cf8(byte *param_1,undefined8 param_2)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte bVar5;
  byte bVar6;
  byte bVar7;
  byte bVar8;
  byte bVar9;
  byte bVar10;
  byte bVar11;
  byte bVar12;
  byte bVar13;
  byte bVar14;
  byte bVar15;
  byte *pbVar16;
  char cVar17;
  byte bVar18;
  ulong uVar19;
  byte *pbVar20;
  int iVar21;
  byte *pbVar22;
  
  sub_128b41(0xe,param_1,param_2);
  iVar21 = 0xd;
  while( true ) {
    bVar1 = param_1[0xd];
    param_1[0xd] = param_1[9];
    param_1[9] = param_1[5];
    bVar2 = param_1[1];
    param_1[1] = bVar1;
    param_1[5] = bVar2;
    bVar1 = param_1[10];
    param_1[10] = param_1[2];
    param_1[2] = bVar1;
    bVar1 = param_1[0xe];
    param_1[0xe] = param_1[6];
    bVar2 = param_1[3];
    param_1[6] = bVar1;
    param_1[3] = param_1[7];
    param_1[7] = param_1[0xb];
    bVar1 = param_1[0xf];
    param_1[0xf] = bVar2;
    param_1[0xb] = bVar1;
    pbVar20 = param_1;
    do {
      cVar17 = '\0';
      pbVar16 = pbVar20;
      do {
        cVar17 = cVar17 + '\x01';
        *pbVar16 = (&DAT_00183868)[*pbVar16];
        pbVar16 = pbVar16 + 4;
      } while (cVar17 != '\x04');
      pbVar20 = pbVar20 + 1;
    } while (param_1 + 4 != pbVar20);
    pbVar20 = param_1;
    sub_128b41(iVar21,param_1,param_2);
    if (iVar21 == 0) break;
    pbVar16 = param_1 + 0x10;
    do {
      bVar1 = *pbVar20;
      bVar2 = pbVar20[1];
      uVar19 = (ulong)pbVar20[2];
      bVar3 = pbVar20[3];
      bVar4 = sub_128b78();
      bVar5 = sub_128b78(bVar4);
      bVar6 = sub_128b78(bVar5);
      bVar7 = sub_128b78(bVar2);
      bVar8 = sub_128b78(bVar7);
      bVar9 = sub_128b78(bVar8);
      bVar18 = (byte)uVar19;
      bVar10 = sub_128b78(uVar19 & 0xff);
      bVar11 = sub_128b78();
      bVar12 = sub_128b78();
      bVar13 = sub_128b78(bVar3);
      bVar14 = sub_128b78(bVar13);
      bVar15 = sub_128b78();
      *pbVar20 = bVar4 ^ bVar5 ^ bVar6 ^ bVar7 ^ bVar9 ^ bVar11 ^ bVar12 ^ bVar15 ^ bVar2 ^ bVar18 ^
                 bVar3;
      pbVar20[1] = bVar7 ^ bVar6 ^ bVar8 ^ bVar9 ^ bVar10 ^ bVar12 ^ bVar14 ^ bVar15 ^ bVar1 ^
                   bVar18 ^ bVar3;
      pbVar22 = pbVar20 + 4;
      pbVar20[2] = bVar5 ^ bVar6 ^ bVar9 ^ bVar10 ^ bVar11 ^ bVar12 ^ bVar13 ^ bVar15 ^ bVar1 ^
                   bVar2 ^ bVar3;
      pbVar20[3] = bVar4 ^ bVar6 ^ bVar8 ^ bVar9 ^ bVar12 ^ bVar13 ^ bVar14 ^ bVar15 ^ bVar1 ^ bVar2
                   ^ bVar18;
      pbVar20 = pbVar22;
    } while (pbVar16 != pbVar22);
    iVar21 = iVar21 + -1;
  }
  return;
}

