/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_sub_118ea8
 * address:    0x118ea8
 * size:       75 bytes, 14 instructions, 1 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   overlay
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_sub_118ea8 @ 00118ea8
// undefined overlay_sub_118ea8()


void overlay_sub_118ea8(undefined4 *param_1)

{
  long lVar1;
  undefined1 *puVar2;
  undefined4 *puVar3;
  
  *(undefined8 *)(param_1 + 2) = 0;
  *(undefined8 *)(param_1 + 4) = 0;
  *(undefined8 *)(param_1 + 6) = 0;
  *(undefined8 *)(param_1 + 8) = 0;
  puVar2 = &DAT_00139168;
  puVar3 = param_1 + 10;
  for (lVar1 = 0xe; lVar1 != 0; lVar1 = lVar1 + -1) {
    *(undefined1 *)puVar3 = *puVar2;
    puVar2 = puVar2 + 1;
    puVar3 = (undefined4 *)((long)puVar3 + 1);
  }
  *(undefined4 *)((long)param_1 + 0x36) = 0xe9;
  *(undefined1 *)((long)param_1 + 0x3a) = 0;
  *param_1 = 0;
  return;
}

