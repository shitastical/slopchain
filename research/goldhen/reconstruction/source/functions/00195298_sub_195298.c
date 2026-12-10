/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_195298
 * address:    0x195298
 * size:       128 bytes, 40 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_195298 @ 00195298
// undefined sub_195298()


void sub_195298(long *param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  long lVar3;
  long lVar4;
  
  for (lVar3 = 0; (int)lVar3 < (int)param_1[1]; lVar3 = lVar3 + 1) {
    puVar1 = (undefined8 *)(*param_1 + lVar3 * 0x18);
    for (lVar4 = 0; (int)lVar4 < *(int *)(puVar1 + 2); lVar4 = lVar4 + 1) {
      puVar2 = (undefined8 *)(puVar1[1] + lVar4 * 0x10);
      (*(code *)0x45f3894c0000015c)(*puVar2);
      (*(code *)0x45f3894c0000015c)(puVar2[1]);
    }
    (*(code *)0x45f3894c0000015c)();
    (*(code *)0x45f3894c0000015c)(*puVar1);
  }
  (*(code *)0x45f3894c0000015c)();
  (*(code *)0x45f3894c0000015c)(param_1);
  return;
}

