/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1292ba
 * address:    0x1292ba
 * size:       57 bytes, 22 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1292ba @ 001292ba
// undefined sub_1292ba()


undefined1  [16] sub_1292ba(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  undefined8 *puVar2;
  undefined1 auVar3 [16];
  
  for (puVar2 = *(undefined8 **)(param_1 + 0x10); puVar2 != (undefined8 *)0x0;
      puVar2 = (undefined8 *)*puVar2) {
    if (puVar2[1] != 0) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(puVar2[1],param_2);
      if (iVar1 == 0) break;
    }
  }
  auVar3._8_8_ = param_4;
  auVar3._0_8_ = puVar2;
  return auVar3;
}

