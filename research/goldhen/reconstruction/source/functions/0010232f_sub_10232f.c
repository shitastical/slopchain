/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10232f
 * address:    0x10232f
 * size:       70 bytes, 23 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10232f @ 0010232f
// undefined sub_10232f()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_10232f(long param_1)

{
  int iVar1;
  long lVar2;
  
  lVar2 = (*_DAT_0019c950)();
  if (((lVar2 != 0) && (*(long *)(param_1 + 0x20) != 0)) &&
     (lVar2 = shellui_sub_103965(param_1), lVar2 != 0)) {
    iVar1 = libkernel_sprx_web_1046d5(lVar2,*(undefined8 *)(param_1 + 0x20),0);
    *(long *)(param_1 + 0x28) = (long)iVar1;
    return 0;
  }
  return 1;
}

