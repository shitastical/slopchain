/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_113e55
 * address:    0x113e55
 * size:       131 bytes, 38 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_113e55 @ 00113e55
// undefined sub_113e55()


void sub_113e55(long param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  long lVar2;
  long lVar3;
  
  lVar3 = *(long *)(param_1 + 8);
  if ((lVar3 != 0) && (param_2 != (undefined4 *)0x0)) {
    lVar2 = *(long *)(lVar3 + 0x40);
    lVar3 = *(long *)(lVar3 + 0x48);
    if ((lVar2 != 0) && (lVar3 != 0)) {
      uVar1 = param_2[3];
      *(undefined4 *)(lVar2 + 4) = *param_2;
      *(undefined4 *)(lVar2 + 8) = param_2[1];
      *(undefined4 *)(lVar2 + 0x14) = param_2[2];
      **(undefined4 **)(lVar2 + 0x118) = uVar1;
      *(undefined8 *)(lVar2 + 0x58) = *(undefined8 *)(param_2 + 4);
      *(undefined8 *)(lVar2 + 0x60) = *(undefined8 *)(param_2 + 6);
      *(undefined8 *)(lVar2 + 0x68) = *(undefined8 *)(param_2 + 8);
      *(undefined8 *)(lVar2 + 0x30) = *(undefined8 *)(param_2 + 10);
      *(undefined8 *)(lVar3 + 0x10) = *(undefined8 *)(param_2 + 0xc);
      *(undefined8 *)(lVar3 + 0x20) = *(undefined8 *)(param_2 + 0xe);
      *(undefined8 *)(lVar3 + 0x18) = *(undefined8 *)(param_2 + 0x10);
    }
  }
  return;
}

