/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12bdb6
 * address:    0x12bdb6
 * size:       80 bytes, 24 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12bdb6 @ 0012bdb6
// undefined sub_12bdb6()


int sub_12bdb6(undefined4 *param_1,undefined8 *param_2,undefined8 *param_3,undefined8 *param_4)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  char cVar3;
  
  *param_1 = 1;
  puVar2 = (undefined8 *)(param_1 + 1);
  cVar3 = '\0';
  if (param_2 != (undefined8 *)0x0) {
    cVar3 = '\b';
    *(undefined8 *)(param_1 + 1) = *param_2;
    puVar2 = (undefined8 *)(param_1 + 3);
  }
  puVar1 = puVar2;
  if (param_3 != (undefined8 *)0x0) {
    puVar1 = puVar2 + 1;
    cVar3 = cVar3 + '\b';
    *puVar2 = *param_3;
  }
  puVar2 = puVar1;
  if (param_4 != (undefined8 *)0x0) {
    puVar2 = puVar1 + 1;
    cVar3 = cVar3 + '\b';
    *puVar1 = *param_4;
  }
  *(char *)((long)param_1 + 2) = cVar3;
  *(undefined1 *)((long)param_1 + 3) = 0;
  return (int)puVar2 - (int)param_1;
}

