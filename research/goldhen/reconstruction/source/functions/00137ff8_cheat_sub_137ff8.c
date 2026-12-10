/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_sub_137ff8
 * address:    0x137ff8
 * size:       157 bytes, 41 instructions, 7 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_sub_137ff8 @ 00137ff8
// undefined cheat_sub_137ff8()


void cheat_sub_137ff8(long *param_1)

{
  undefined8 *puVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  byte bVar6;
  
  bVar6 = 0;
  if (*param_1 == 0) {
    puVar1 = (undefined8 *)sub_11c085(0x38);
    *param_1 = (long)puVar1;
    puVar3 = (undefined4 *)&stack0x00000008;
    puVar4 = puVar1 + 2;
    for (lVar2 = 10; lVar2 != 0; lVar2 = lVar2 + -1) {
      *(undefined4 *)puVar4 = *puVar3;
      puVar3 = puVar3 + (ulong)bVar6 * -2 + 1;
      puVar4 = (undefined8 *)((long)puVar4 + (ulong)bVar6 * -8 + 4);
    }
    *puVar1 = 0;
    puVar1[1] = 0;
  }
  else {
    if (*param_1 == param_1[1]) {
      puVar1 = (undefined8 *)sub_11c085(0x38);
      puVar4 = (undefined8 *)*param_1;
      param_1[1] = (long)puVar1;
      puVar3 = (undefined4 *)&stack0x00000008;
      puVar5 = puVar1 + 2;
      for (lVar2 = 10; lVar2 != 0; lVar2 = lVar2 + -1) {
        *(undefined4 *)puVar5 = *puVar3;
        puVar3 = puVar3 + (ulong)bVar6 * -2 + 1;
        puVar5 = (undefined8 *)((long)puVar5 + (ulong)bVar6 * -8 + 4);
      }
      *puVar1 = 0;
      puVar1[1] = puVar4;
      *puVar4 = puVar1;
      return;
    }
    puVar1 = (undefined8 *)sub_11c085(0x38);
    puVar4 = (undefined8 *)param_1[1];
    puVar3 = (undefined4 *)&stack0x00000008;
    puVar5 = puVar1 + 2;
    for (lVar2 = 10; lVar2 != 0; lVar2 = lVar2 + -1) {
      *(undefined4 *)puVar5 = *puVar3;
      puVar3 = puVar3 + (ulong)bVar6 * -2 + 1;
      puVar5 = (undefined8 *)((long)puVar5 + (ulong)bVar6 * -8 + 4);
    }
    *puVar1 = 0;
    puVar1[1] = puVar4;
    *puVar4 = puVar1;
  }
  param_1[1] = (long)puVar1;
  return;
}

