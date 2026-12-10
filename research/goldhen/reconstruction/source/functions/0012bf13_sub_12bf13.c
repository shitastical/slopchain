/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12bf13
 * address:    0x12bf13
 * size:       56 bytes, 23 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12bf13 @ 0012bf13
// undefined sub_12bf13()


void sub_12bf13(long param_1,long param_2)

{
  long lVar1;
  long lVar2;
  
  lVar1 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(param_2 + 1,1);
  if (lVar1 != 0) {
    for (lVar2 = 0; (lVar2 != param_2 && (*(char *)(param_1 + lVar2) != '\0')); lVar2 = lVar2 + 1) {
      *(char *)(lVar1 + lVar2) = *(char *)(param_1 + lVar2);
    }
  }
  return;
}

