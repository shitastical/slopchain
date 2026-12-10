/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e858
 * address:    0x12e858
 * size:       245 bytes, 63 instructions, 13 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e858 @ 0012e858
// undefined sub_12e858()


undefined8
sub_12e858(long param_1,undefined4 param_2,int param_3,int param_4,int param_5,undefined4 param_6)

{
  uint uVar1;
  undefined8 uVar2;
  long lVar3;
  
  uVar1 = sub_12e7eb(param_2,param_4,param_6);
  uVar2 = 0xfffffffe;
  if ((((param_1 != 0) && (uVar2 = 0xffffd8f0, param_3 == 8)) && (param_5 - 1U < 9)) &&
     ((param_4 == 0xf || (param_4 == -0xf)))) {
    *(undefined4 *)(param_1 + 0x58) = 0;
    *(undefined8 *)(param_1 + 0x60) = 1;
    *(undefined8 *)(param_1 + 0x30) = 0;
    *(undefined8 *)(param_1 + 0x68) = 0;
    *(undefined8 *)(param_1 + 0x10) = 0;
    *(undefined8 *)(param_1 + 0x28) = 0;
    if (*(long *)(param_1 + 0x40) == 0) {
      *(code **)(param_1 + 0x40) = sub_12a4ae;
    }
    if (*(long *)(param_1 + 0x48) == 0) {
      *(undefined1 **)(param_1 + 0x48) = &LAB_0012a4bf;
    }
    lVar3 = (**(code **)(param_1 + 0x40))(*(undefined8 *)(param_1 + 0x50),1,0x4df78);
    uVar2 = 0xfffffffc;
    if (lVar3 != 0) {
      *(long *)(param_1 + 0x38) = lVar3;
      uVar2 = sub_12e478(lVar3,0,0,uVar1 | 0x2000);
      if ((int)uVar2 != 0) {
        sub_12d740(param_1);
        uVar2 = 0xffffd8f0;
      }
    }
  }
  return uVar2;
}

