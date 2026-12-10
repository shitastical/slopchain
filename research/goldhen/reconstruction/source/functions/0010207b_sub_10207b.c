/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10207b
 * address:    0x10207b
 * size:       83 bytes, 27 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10207b @ 0010207b
// undefined sub_10207b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_10207b(long *param_1)

{
  undefined8 uVar1;
  long lVar2;
  
  uVar1 = 1;
  if (param_1 != (long *)0x0) {
    if (*param_1 != 0) {
      lVar2 = sce_party_daemon_priv(*param_1,0);
      if (lVar2 == 0) {
        (*_DAT_0019c968)(*param_1 + 10,0,6);
      }
      else {
        (*_DAT_0019c970)(*param_1 + 10,lVar2,6);
      }
      uVar1 = 0;
    }
    return uVar1;
  }
  return uVar1;
}

