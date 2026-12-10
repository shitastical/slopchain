/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11e478
 * address:    0x11e478
 * size:       234 bytes, 40 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11e478 @ 0011e478
// undefined sub_11e478()


void sub_11e478(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined8 param_8,
                 undefined8 param_9,undefined8 param_10,undefined8 param_11,undefined8 param_12,
                 undefined8 param_13,undefined8 param_14)

{
  char in_AL;
  long lVar1;
  undefined4 local_2d0;
  undefined4 local_2cc;
  undefined1 *local_2c8;
  undefined1 *local_2c0;
  undefined1 local_2b8 [512];
  undefined1 local_b8 [8];
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined8 local_90;
  undefined8 local_88;
  undefined8 local_78;
  undefined8 local_68;
  undefined8 local_58;
  undefined8 local_48;
  undefined8 local_38;
  undefined8 local_28;
  undefined8 local_18;
  
  if (in_AL != '\0') {
    local_88 = param_1;
    local_78 = param_2;
    local_68 = param_3;
    local_58 = param_4;
    local_48 = param_5;
    local_38 = param_6;
    local_28 = param_7;
    local_18 = param_8;
  }
  local_2c8 = &stack0x00000008;
  local_2c0 = local_b8;
  local_2d0 = 8;
  local_2cc = 0x30;
  local_b0 = param_10;
  local_a8 = param_11;
  local_a0 = param_12;
  local_98 = param_13;
  local_90 = param_14;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._78_8_)(local_2b8,param_9,&local_2d0);
  lVar1 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._35_8_)(DAT_0018a9d0,local_2b8);
  if (lVar1 != 0) {
    (*(code *)s__text__ZN12Game_Overlay22Update__0018a4a6._2_8_)(lVar1);
  }
  return;
}

