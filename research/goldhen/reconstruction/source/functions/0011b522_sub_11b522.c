/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11b522
 * address:    0x11b522
 * size:       105 bytes, 33 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11b522 @ 0011b522
// undefined sub_11b522()


void sub_11b522(undefined8 param_1,ulong param_2,undefined8 *param_3)

{
  int iVar1;
  undefined8 local_60;
  ulong local_58;
  undefined8 local_50;
  
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._14_8_)();
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_60,0,0x38);
  local_58 = param_2 & 0xffffffff;
  local_50 = param_1;
  sub_11b1df((long)iVar1,1,&local_60);
  *param_3 = local_60;
  return;
}

