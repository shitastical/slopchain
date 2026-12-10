/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1052dc
 * address:    0x1052dc
 * size:       135 bytes, 41 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1052dc @ 001052dc
// undefined sub_1052dc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_1052dc(long param_1,long param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  float fVar3;
  float fVar4;
  
  if ((param_1 == 0) || (param_2 == 0)) {
    uVar2 = 0;
  }
  else {
    uVar2 = sub_113e99(6);
    (*_DAT_0019c968)(uVar2,0,6);
    pcVar1 = _DAT_0019c970;
    fVar3 = (float)sub_105f2a(param_1);
    fVar4 = (float)sub_105f2a(param_2);
    if (fVar3 <= fVar4) {
      param_1 = param_2;
    }
    (*pcVar1)(uVar2,param_1,5);
  }
  return uVar2;
}

