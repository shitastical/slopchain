/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1951c7
 * address:    0x1951c7
 * size:       161 bytes, 49 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1951c7 @ 001951c7
// undefined sub_1951c7()


void sub_1951c7(long param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  code *pcVar2;
  undefined8 uVar3;
  long lVar4;
  undefined8 *puVar5;
  
  if (*(int *)(param_1 + 0x10) % 10 == 0) {
    uVar3 = (*(code *)0x14e6e8d589fe894c)
                      (*(undefined8 *)(param_1 + 8),(long)(*(int *)(param_1 + 0x10) + 10) << 4);
    *(undefined8 *)(param_1 + 8) = uVar3;
  }
  iVar1 = *(int *)(param_1 + 0x10);
  *(int *)(param_1 + 0x10) = iVar1 + 1;
  pcVar2 = DAT_00196ab4;
  puVar5 = (undefined8 *)((long)iVar1 * 0x10 + *(long *)(param_1 + 8));
  lVar4 = (*(code *)0x840f0018247c8348)(param_2);
  uVar3 = (*pcVar2)(lVar4 + 1);
  pcVar2 = DAT_00196ab4;
  *puVar5 = uVar3;
  lVar4 = (*(code *)0x840f0018247c8348)(param_3);
  uVar3 = (*pcVar2)(lVar4 + 1);
  puVar5[1] = uVar3;
  (*DAT_00196a94)(*puVar5,param_2);
                    /* WARNING: Could not recover jumptable at 0x00195262. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*DAT_00196a94)(puVar5[1],param_3);
  return;
}

