/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1019fc
 * address:    0x1019fc
 * size:       126 bytes, 36 instructions, 4 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1019fc @ 001019fc
// undefined sub_1019fc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1019fc(undefined8 param_1,undefined8 *param_2)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 local_20;
  
  local_20 = 0;
  uVar3 = 1;
  iVar1 = sub_103d45(param_1,&local_20,param_2[1],param_2[2]);
  if (iVar1 == 0) {
    uVar3 = 0;
    *param_2 = local_20;
    lVar2 = (*_DAT_0019c950)(param_2 + 3);
    if (lVar2 != 0) {
      sub_103b13(param_1,*param_2,param_2[1],7,param_2 + 3);
    }
  }
  return uVar3;
}

