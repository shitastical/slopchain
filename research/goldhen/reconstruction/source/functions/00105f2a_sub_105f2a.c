/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_105f2a
 * address:    0x105f2a
 * size:       91 bytes, 27 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_105f2a @ 00105f2a
// undefined sub_105f2a()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_105f2a(long param_1)

{
  double dVar1;
  int iVar2;
  long lVar3;
  bool bVar4;
  undefined1 auVar5 [64];
  
  lVar3 = 0;
  iVar2 = 0;
  auVar5 = ZEXT1264(ZEXT812(0));
  do {
    if (*(char *)(param_1 + lVar3) == '.') {
      iVar2 = 7 - (int)lVar3;
    }
    else {
      dVar1 = (double)(*(char *)(param_1 + lVar3) + -0x30) + (double)auVar5._0_4_ * DAT_0019afc8;
      auVar5 = ZEXT864(CONCAT44((int)((ulong)dVar1 >> 0x20),(float)dVar1));
    }
    lVar3 = lVar3 + 1;
  } while (lVar3 != 8);
  while (bVar4 = iVar2 != 0, iVar2 = iVar2 + -1, bVar4) {
    auVar5 = ZEXT1664(CONCAT124(auVar5._4_12_,auVar5._0_4_ / _DAT_0019afd0));
  }
  return auVar5._0_8_;
}

