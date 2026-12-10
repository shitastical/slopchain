/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1173bc
 * address:    0x1173bc
 * size:       59 bytes, 18 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1173bc @ 001173bc
// undefined sub_1173bc()


undefined1 sub_1173bc(undefined8 param_1)

{
  undefined1 uVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStack_48 [6];
  undefined8 uStack_30;
  undefined4 auStack_28 [8];
  
  bVar5 = 0;
  uStack_30 = 0x1173d3;
  monitor_util_info_sce(auStack_28,param_1);
  puVar3 = auStack_28;
  puVar4 = auStack_48;
  for (lVar2 = 8; lVar2 != 0; lVar2 = lVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + (ulong)bVar5 * -2 + 1;
    puVar4 = puVar4 + (ulong)bVar5 * -2 + 1;
  }
  uVar1 = sub_1171a0(1);
  return uVar1;
}

