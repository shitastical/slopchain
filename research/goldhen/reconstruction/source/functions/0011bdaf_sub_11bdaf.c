/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11bdaf
 * address:    0x11bdaf
 * size:       137 bytes, 47 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11bdaf @ 0011bdaf
// undefined sub_11bdaf()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_11bdaf(int *param_1)

{
  int iVar1;
  undefined8 *puVar2;
  long lVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  int iVar6;
  
  lVar3 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)((long)(*param_1 * 2),0x18);
  uVar4 = 0xffffffff;
  if (lVar3 != 0) {
    iVar1 = *param_1;
    param_1[1] = 0;
    puVar2 = *(undefined8 **)(param_1 + 2);
    *(long *)(param_1 + 2) = lVar3;
    *param_1 = iVar1 * 2;
    puVar5 = puVar2;
    for (iVar6 = 0; iVar6 < iVar1; iVar6 = iVar6 + 1) {
      if ((*(int *)(puVar5 + 1) != 0) &&
         (uVar4 = binloader_sub_11bd1f(param_1,*puVar5,puVar5[2]), (int)uVar4 != 0)) {
        return uVar4;
      }
      puVar5 = puVar5 + 3;
    }
    (*ram0x0018a690)(puVar2);
    uVar4 = 0;
  }
  return uVar4;
}

