/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_100863
 * address:    0x100863
 * size:       145 bytes, 46 instructions, 9 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_100863 @ 00100863
// undefined sub_100863()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sub_100863(long param_1)

{
  int iVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  
  lVar4 = 0;
  lVar3 = sub_100384(*(undefined8 *)(param_1 + 8));
  if (lVar3 != 0) {
    lVar4 = *(long *)(lVar3 + 0x10);
  }
  iVar1 = (*_DAT_0019c838)(param_1);
  if ((((iVar1 != 0) || (*(int *)(param_1 + 4) != 0)) && (lVar4 != 0)) &&
     (*(short *)(lVar4 + 0x50) == 2)) {
    iVar2 = sub_1007f0(lVar4 + 0x260);
    if (iVar2 == 0) {
      iVar1 = 0;
      (*_DAT_0019c970)(lVar4,lVar4 + 0x260,0xa0);
      (*_DAT_0019c968)(lVar4 + 0xa0,0,0x360);
      *(undefined4 *)(param_1 + 4) = 0;
    }
  }
  return iVar1;
}

