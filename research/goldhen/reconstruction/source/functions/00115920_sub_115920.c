/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_115920
 * address:    0x115920
 * size:       119 bytes, 34 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_115920 @ 00115920
// undefined sub_115920()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_115920(long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 in_RAX;
  long lVar1;
  
  if (param_1 != 0) {
    if (*(char *)(param_1 + 0x110) != '\0') {
      for (lVar1 = 0; (int)lVar1 < (int)(uint)*(byte *)(param_1 + 0x110); lVar1 = lVar1 + 1) {
        off(*(undefined8 *)(*(long *)(param_1 + 0x108) + lVar1 * 8),1,1);
        (*ram0x0018a690)(*(undefined8 *)(*(long *)(param_1 + 0x108) + lVar1 * 8));
      }
      (*ram0x0018a690)();
    }
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_1,0,0x118);
    *(undefined1 *)(param_1 + 0x100) = 0xff;
    return param_3;
  }
  return in_RAX;
}

