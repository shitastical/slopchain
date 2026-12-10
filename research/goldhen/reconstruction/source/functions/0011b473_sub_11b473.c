/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11b473
 * address:    0x11b473
 * size:       175 bytes, 45 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11b473 @ 0011b473
// undefined sub_11b473()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong sub_11b473(undefined8 param_1,long param_2,undefined8 *param_3)

{
  ulong uVar1;
  undefined1 local_470 [1024];
  undefined1 local_70 [64];
  undefined8 local_30;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(local_470,0,0x448);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(local_470,param_1,0x400);
  if (param_2 != 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(local_70,param_2,0x40);
  }
  local_30 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x114);
  uVar1 = sub_11b214(7,local_470);
  if ((int)uVar1 == 0) {
    *param_3 = local_30;
  }
  else {
    *param_3 = 0;
    (*ram0x0018a690)();
    uVar1 = uVar1 & 0xffffffff;
  }
  return uVar1;
}

