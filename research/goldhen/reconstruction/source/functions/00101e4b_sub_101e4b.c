/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_101e4b
 * address:    0x101e4b
 * size:       94 bytes, 29 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_101e4b @ 00101e4b
// undefined sub_101e4b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool sub_101e4b(long param_1,int *param_2)

{
  long lVar1;
  
  lVar1 = *(long *)(param_1 + 0x10);
  while( true ) {
    if (lVar1 == 0) {
      return true;
    }
    if (*(int *)(lVar1 + 0x88) == *param_2) break;
    lVar1 = *(long *)(lVar1 + 0x10);
  }
  param_2[1] = (uint)*(ushort *)(lVar1 + 0x380);
  (*_DAT_0019c970)(param_2 + 2,lVar1 + 0x284,0x20);
  return *(int *)(lVar1 + 0x88) != *param_2;
}

