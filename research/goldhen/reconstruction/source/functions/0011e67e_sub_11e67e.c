/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11e67e
 * address:    0x11e67e
 * size:       295 bytes, 58 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11e67e @ 0011e67e
// undefined sub_11e67e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_11e67e(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined8 param_8,
                 long param_9,undefined8 param_10,undefined8 param_11,undefined8 param_12,
                 undefined8 param_13,undefined8 param_14)

{
  char in_AL;
  long lVar1;
  long lVar2;
  undefined4 local_2e0;
  undefined4 local_2dc;
  undefined1 *local_2d8;
  undefined1 *local_2d0;
  undefined1 local_2c8 [512];
  undefined1 local_c8 [8];
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined8 local_88;
  undefined8 local_78;
  undefined8 local_68;
  undefined8 local_58;
  undefined8 local_48;
  undefined8 local_38;
  undefined8 local_28;
  
  if (in_AL != '\0') {
    local_98 = param_1;
    local_88 = param_2;
    local_78 = param_3;
    local_68 = param_4;
    local_58 = param_5;
    local_48 = param_6;
    local_38 = param_7;
    local_28 = param_8;
  }
  lVar2 = 0;
  local_c0 = param_10;
  local_b8 = param_11;
  local_b0 = param_12;
  local_a8 = param_13;
  local_a0 = param_14;
  lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_9);
  if (lVar1 != 0) {
    lVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x300);
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(lVar2,param_9);
    sub_127fdc(lVar2);
    param_9 = lVar2;
  }
  local_2d8 = &stack0x00000008;
  local_2e0 = 8;
  local_2d0 = local_c8;
  local_2dc = 0x30;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._78_8_)(local_2c8,param_9,&local_2e0);
  if (lVar2 != 0) {
    (*ram0x0018a690)(lVar2);
  }
  (*(code *)s__text__ZN12Game_Overlay21Update__0018a43d._11_8_)(DAT_0018a9d0,local_2c8);
  return;
}

