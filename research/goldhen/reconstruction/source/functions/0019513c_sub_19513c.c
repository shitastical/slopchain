/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_19513c
 * address:    0x19513c
 * size:       139 bytes, 41 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_19513c @ 0019513c
// undefined sub_19513c()


undefined8 * sub_19513c(long *param_1,undefined8 param_2)

{
  code *pcVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 *puVar4;
  
  if ((int)param_1[1] % 10 == 0) {
    lVar2 = (*(code *)0x14e6e8d589fe894c)(*param_1,(long)((int)param_1[1] + 10) * 0x18);
    *param_1 = lVar2;
  }
  lVar2 = param_1[1];
  *(int *)(param_1 + 1) = (int)lVar2 + 1;
  pcVar1 = DAT_00196ab4;
  puVar4 = (undefined8 *)((long)(int)lVar2 * 0x18 + *param_1);
  *(undefined4 *)(puVar4 + 2) = 0;
  lVar2 = (*(code *)0x840f0018247c8348)(param_2);
  uVar3 = (*pcVar1)(lVar2 + 1);
  *puVar4 = uVar3;
  (*DAT_00196a94)(uVar3,param_2);
  uVar3 = (*DAT_00196ab4)(0xa0);
  puVar4[1] = uVar3;
  return puVar4;
}

