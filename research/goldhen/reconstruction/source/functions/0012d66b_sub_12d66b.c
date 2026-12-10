/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12d66b
 * address:    0x12d66b
 * size:       161 bytes, 52 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12d66b @ 0012d66b
// undefined sub_12d66b()


uint sub_12d66b(uint param_1,byte *param_2,ulong param_3)

{
  uint uVar1;
  long lVar2;
  byte *pbVar3;
  
  param_1 = ~param_1;
  for (pbVar3 = param_2; (byte *)0x3 < param_2 + (param_3 - (long)pbVar3); pbVar3 = pbVar3 + 4) {
    uVar1 = param_1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)param_1 ^ *pbVar3) * 4);
    uVar1 = uVar1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)uVar1 ^ pbVar3[1]) * 4);
    uVar1 = uVar1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)uVar1 ^ pbVar3[2]) * 4);
    param_1 = uVar1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)uVar1 ^ pbVar3[3]) * 4);
  }
  for (lVar2 = 0; param_3 + (param_3 >> 2) * -4 != lVar2; lVar2 = lVar2 + 1) {
    param_1 = param_1 >> 8 ^
              *(uint *)(&DAT_001848c8 +
                       (ulong)(byte)((byte)param_1 ^ param_2[lVar2 + (param_3 >> 2) * 4]) * 4);
  }
  return ~param_1;
}

