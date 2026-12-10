/*
 * GoldHEN 2.4b18.14 reconstruction -- ftp_sub_1920e4
 * address:    0x1920e4
 * size:       220 bytes, 37 instructions, 3 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   ftp
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ftp_sub_1920e4 @ 001920e4
// undefined ftp_sub_1920e4()


void ftp_sub_1920e4(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined8 param_8,
                 undefined8 param_9,undefined8 param_10,undefined8 param_11,undefined8 param_12,
                 undefined8 param_13,undefined8 param_14)

{
  char in_AL;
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
  (*(code *)0x774974f0fa80c7ff)(local_2b8,param_9,&local_2d0);
  sub_191fe4(4,local_2b8);
  return;
}

