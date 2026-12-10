/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11b318
 * address:    0x11b318
 * size:       111 bytes, 33 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11b318 @ 0011b318
// undefined sub_11b318()


void sub_11b318(undefined8 *param_1,undefined4 *param_2)

{
  undefined8 local_28;
  long local_20;
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_28,0,0x10);
  sub_11b214(5,&local_28);
  if (local_20 != 0) {
    local_28 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(local_20 << 4);
    sub_11b214(5,&local_28);
    *param_2 = (undefined4)local_20;
    *param_1 = local_28;
  }
  return;
}

