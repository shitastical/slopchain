/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_195933
 * address:    0x195933
 * size:       133 bytes, 49 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_195933 @ 00195933
// undefined sub_195933()


long sub_195933(long param_1,ulong param_2,long param_3,ulong param_4)

{
  long lVar1;
  long lVar2;
  ulong uVar3;
  ulong uVar4;
  
  if (param_1 == 0) {
    return 0;
  }
  if (((param_2 != 0) && (param_3 != 0)) && (param_4 != 0)) {
    lVar1 = (*(code *)0x840f0018247c8348)();
    lVar2 = (*(code *)0x840f0018247c8348)(param_3);
    if ((ulong)(lVar2 + lVar1) < param_2) {
      uVar4 = (param_2 - 1) - lVar1;
      if (param_4 < uVar4) {
        uVar4 = param_4;
      }
      for (uVar3 = 0; uVar4 != uVar3; uVar3 = uVar3 + 1) {
        *(undefined1 *)(param_1 + lVar1 + uVar3) = *(undefined1 *)(param_3 + uVar3);
      }
      *(undefined1 *)(param_1 + lVar1 + uVar4) = 0;
      return lVar1 + uVar4;
    }
  }
  return 0;
}

