/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_118137
 * address:    0x118137
 * size:       35 bytes, 13 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_118137 @ 00118137
// undefined sub_118137()


bool sub_118137(void)

{
  undefined4 uVar1;
  long lVar2;
  undefined4 *in_RCX;
  
  lVar2 = sub_11810b();
  if (lVar2 != 0) {
    uVar1 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._8_8_)();
    *in_RCX = uVar1;
  }
  return lVar2 != 0;
}

