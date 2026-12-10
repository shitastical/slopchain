/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10333b
 * address:    0x10333b
 * size:       183 bytes, 61 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10333b @ 0010333b
// undefined sub_10333b()


undefined8
sub_10333b(undefined8 param_1,undefined4 param_2,undefined8 param_3,undefined8 param_4,
            undefined4 param_5)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  
  iVar1 = sub_105922(param_3,0x601,0x180,param_1);
  if (iVar1 == -1) {
    uVar3 = 0xffffffff;
    lVar2 = 0;
  }
  else {
    uVar3 = 0xffffffff;
    lVar2 = sub_113e99(param_5);
    if (lVar2 != 0) {
      uVar3 = 0;
      sub_105c09(param_2,param_4,0,param_1);
      sub_10586a(param_2,lVar2,param_5,param_1);
      sub_1058c6(iVar1,lVar2,param_5,param_1);
    }
  }
  sub_113eb1(lVar2);
  if (iVar1 != -1) {
    sub_10597e(iVar1,param_1);
  }
  return uVar3;
}

