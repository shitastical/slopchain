/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_117aa0
 * address:    0x117aa0
 * size:       72 bytes, 29 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_117aa0 @ 00117aa0
// undefined sub_117aa0()


undefined1  [16] sub_117aa0(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined1 auVar4 [16];
  
  lVar3 = 0;
  do {
    if (*(int *)(param_1 + 0x10) <= (int)lVar3) {
      lVar2 = 0;
      goto LAB_00117ae0;
    }
    lVar2 = lVar3 * 0x10;
    lVar3 = lVar3 + 1;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (*(undefined8 *)(*(long *)(param_1 + 8) + lVar2),param_2);
  } while (iVar1 != 0);
  lVar2 = *(long *)(param_1 + 8) + lVar2;
LAB_00117ae0:
  auVar4._8_8_ = param_4;
  auVar4._0_8_ = lVar2;
  return auVar4;
}

