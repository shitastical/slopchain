/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128b41
 * address:    0x128b41
 * size:       55 bytes, 17 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128b41 @ 00128b41
// undefined sub_128b41()


void sub_128b41(uint param_1,long param_2,long param_3)

{
  byte *pbVar1;
  long lVar2;
  long lVar3;
  byte *pbVar4;
  
  lVar2 = 0;
  do {
    pbVar4 = (byte *)(param_2 + lVar2);
    lVar3 = 0;
    do {
      pbVar1 = (byte *)(lVar2 + param_3 + (ulong)((param_1 & 0xff) << 4) + lVar3);
      lVar3 = lVar3 + 1;
      *pbVar4 = *pbVar4 ^ *pbVar1;
      pbVar4 = pbVar4 + 1;
    } while (lVar3 != 4);
    lVar2 = lVar2 + 4;
  } while (lVar2 != 0x10);
  return;
}

