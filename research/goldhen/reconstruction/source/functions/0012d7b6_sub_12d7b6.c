/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12d7b6
 * address:    0x12d7b6
 * size:       220 bytes, 49 instructions, 11 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12d7b6 @ 0012d7b6
// undefined sub_12d7b6()


undefined1  [16] sub_12d7b6(long param_1,int param_2,undefined8 param_3,undefined8 param_4)

{
  undefined4 *puVar1;
  undefined8 uVar2;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  
  if (param_1 != 0) {
    if ((param_2 == 0xf) || (uVar2 = 0xffffd8f0, param_2 == -0xf)) {
      *(undefined4 *)(param_1 + 0x58) = 0;
      *(undefined8 *)(param_1 + 0x60) = 0;
      *(undefined8 *)(param_1 + 0x30) = 0;
      *(undefined8 *)(param_1 + 0x10) = 0;
      *(undefined8 *)(param_1 + 0x28) = 0;
      *(undefined8 *)(param_1 + 0x68) = 0;
      if (*(long *)(param_1 + 0x40) == 0) {
        *(code **)(param_1 + 0x40) = sub_12a4ae;
      }
      if (*(long *)(param_1 + 0x48) == 0) {
        *(undefined1 **)(param_1 + 0x48) = &LAB_0012a4bf;
      }
      puVar1 = (undefined4 *)(**(code **)(param_1 + 0x40))(*(undefined8 *)(param_1 + 0x50),1,0xa0d0)
      ;
      uVar2 = 0xfffffffc;
      if (puVar1 != (undefined4 *)0x0) {
        *(undefined4 **)(param_1 + 0x38) = puVar1;
        uVar2 = 0;
        *puVar1 = 0;
        puVar1[0x2833] = 1;
        *(undefined8 *)(puVar1 + 0x82e) = 0;
        *(undefined8 *)(puVar1 + 0x830) = 1;
        puVar1[0x832] = param_2;
      }
    }
    auVar3._8_8_ = param_4;
    auVar3._0_8_ = uVar2;
    return auVar3;
  }
  auVar4._8_8_ = param_3;
  auVar4._0_8_ = 0xfffffffe;
  return auVar4;
}

