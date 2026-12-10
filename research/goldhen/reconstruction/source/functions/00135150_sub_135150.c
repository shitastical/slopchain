/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_135150
 * address:    0x135150
 * size:       86 bytes, 31 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_135150 @ 00135150
// undefined sub_135150()


undefined8
sub_135150(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined4 param_5)

{
  int iVar1;
  undefined8 uVar2;
  undefined4 local_1c;
  
  iVar1 = sub_131239(param_1,param_2,0,param_5,&local_1c);
  if (iVar1 != 0) {
    uVar2 = sub_135123(param_1,local_1c,param_3,param_4,param_5);
    return uVar2;
  }
  return 0;
}

