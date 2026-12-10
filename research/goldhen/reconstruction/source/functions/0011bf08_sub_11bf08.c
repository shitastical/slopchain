/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11bf08
 * address:    0x11bf08
 * size:       131 bytes, 42 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11bf08 @ 0011bf08
// undefined sub_11bf08()


undefined8 sub_11bf08(int *param_1,undefined8 param_2)

{
  uint uVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  long lVar4;
  ulong uVar5;
  int iVar6;
  
  iVar6 = 8;
  uVar1 = sub_11bc2a();
  uVar5 = (ulong)uVar1;
  while( true ) {
    lVar4 = (long)(int)uVar5 * 0x18;
    puVar2 = (undefined8 *)(*(long *)(param_1 + 2) + lVar4);
    if ((*(int *)(puVar2 + 1) == 1) &&
       (uVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(*puVar2,param_2),
       (int)uVar3 == 0)) break;
    iVar6 = iVar6 + -1;
    uVar5 = (long)((int)uVar5 + 1) % (long)*param_1 & 0xffffffff;
    if (iVar6 == 0) {
      return 0xfffffffd;
    }
  }
  puVar2 = (undefined8 *)(*(long *)(param_1 + 2) + lVar4);
  *(undefined4 *)(puVar2 + 1) = 0;
  puVar2[2] = 0;
  *puVar2 = 0;
  param_1[1] = param_1[1] + -1;
  return uVar3;
}

