/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_128018
 * address:    0x128018
 * size:       102 bytes, 33 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_128018 @ 00128018
// undefined sub_128018()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_128018(long param_1)

{
  double dVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  bool bVar5;
  undefined1 auVar6 [64];
  
  iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)();
  auVar6 = ZEXT1264(ZEXT812(0));
  iVar4 = 0;
  for (lVar3 = 0; (int)lVar3 < iVar2; lVar3 = lVar3 + 1) {
    if (*(char *)(param_1 + lVar3) == '.') {
      iVar4 = (iVar2 + -1) - (int)lVar3;
    }
    else {
      dVar1 = (double)(*(char *)(param_1 + lVar3) + -0x30) + (double)auVar6._0_4_ * _DAT_00188e40;
      auVar6 = ZEXT864(CONCAT44((int)((ulong)dVar1 >> 0x20),(float)dVar1));
    }
  }
  while (bVar5 = iVar4 != 0, iVar4 = iVar4 + -1, bVar5) {
    auVar6 = ZEXT1664(CONCAT124(auVar6._4_12_,auVar6._0_4_ / DAT_001856f8));
  }
  return auVar6._0_8_;
}

