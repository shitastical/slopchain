/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12807e
 * address:    0x12807e
 * size:       86 bytes, 32 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12807e @ 0012807e
// undefined sub_12807e()


bool sub_12807e(long param_1,long param_2)

{
  int iVar1;
  ulong uVar2;
  ulong uVar3;
  
  if (param_1 == 0) {
    return false;
  }
  if (param_2 != 0) {
    uVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)();
    uVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
    if (uVar3 <= uVar2) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                        (param_1 + (uVar2 - uVar3),param_2,uVar3);
      return iVar1 == 0;
    }
  }
  return false;
}

