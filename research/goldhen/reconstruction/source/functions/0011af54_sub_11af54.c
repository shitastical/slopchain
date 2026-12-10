/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11af54
 * address:    0x11af54
 * size:       135 bytes, 33 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11af54 @ 0011af54
// undefined sub_11af54()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_11af54(undefined8 param_1,char param_2)

{
  int iVar1;
  undefined8 local_10;
  
  local_10 = 0;
  if (param_2 == '\0') {
    local_10 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(6);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_10,0,6);
    iVar1 = sub_11be38(ram0x0018a370,param_1,&local_10);
    if (iVar1 == 0) {
      return local_10;
    }
    (*ram0x0018a690)(local_10);
  }
  local_10 = sub_11aed8(param_1);
  binloader_sub_11bd1f(ram0x0018a370,param_1,local_10);
  return local_10;
}

