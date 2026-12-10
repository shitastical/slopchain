/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_117bb9
 * address:    0x117bb9
 * size:       128 bytes, 40 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_117bb9 @ 00117bb9
// undefined sub_117bb9()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_117bb9(long *param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  long lVar3;
  long lVar4;
  
  for (lVar3 = 0; (int)lVar3 < (int)param_1[1]; lVar3 = lVar3 + 1) {
    puVar1 = (undefined8 *)(*param_1 + lVar3 * 0x18);
    lVar4 = 0;
    while( true ) {
      if (*(int *)(puVar1 + 2) <= (int)lVar4) break;
      puVar2 = (undefined8 *)(puVar1[1] + lVar4 * 0x10);
      (*ram0x0018a690)(*puVar2);
      (*ram0x0018a690)(puVar2[1]);
      lVar4 = lVar4 + 1;
    }
    (*ram0x0018a690)();
    (*ram0x0018a690)(*puVar1);
  }
  (*ram0x0018a690)();
                    /* WARNING: Could not recover jumptable at 0x00117c33. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a690)(param_1);
  return;
}

