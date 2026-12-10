/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_137e46
 * address:    0x137e46
 * size:       148 bytes, 44 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_137e46 @ 00137e46
// undefined sub_137e46()


undefined8
sub_137e46(long param_1,long param_2,undefined8 param_3,undefined8 param_4,undefined8 param_5,
            undefined4 param_6)

{
  int iVar1;
  undefined8 uVar2;
  undefined1 local_98 [120];
  
  if ((param_1 == 0) || (param_2 == 0)) {
    uVar2 = 0xffffffea;
  }
  else {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_98,0,0x70);
    iVar1 = sub_130c52(local_98,param_1,0);
    uVar2 = 0xffffffff;
    if (iVar1 != 0) {
      uVar2 = patches_xml(local_98,param_2,param_3,param_4,param_5,param_6);
    }
  }
  return uVar2;
}

