/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_118ef4
 * address:    0x118ef4
 * size:       75 bytes, 15 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_118ef4 @ 00118ef4
// undefined sub_118ef4()


void sub_118ef4(undefined4 *param_1,undefined4 param_2)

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
  *param_1 = param_2;
  return;
}

