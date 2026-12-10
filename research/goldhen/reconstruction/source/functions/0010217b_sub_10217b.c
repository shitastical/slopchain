/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10217b
 * address:    0x10217b
 * size:       124 bytes, 37 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10217b @ 0010217b
// undefined sub_10217b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool sub_10217b(long param_1)

{
  int iVar1;
  long lVar2;
  bool bVar3;
  
  if (((param_1 == 0) || (*(long *)(param_1 + 0x440) == 0)) ||
     (lVar2 = sub_113e99(0x114), lVar2 == 0)) {
    bVar3 = true;
  }
  else {
    iVar1 = sce_party_daemon_png(param_1,param_1 + 0x400,lVar2,0);
    bVar3 = iVar1 != 0;
    if (!bVar3) {
      (*_DAT_0019c970)(*(undefined8 *)(param_1 + 0x440),lVar2,0x114);
    }
    sub_113eb1(lVar2);
  }
  return bVar3;
}

