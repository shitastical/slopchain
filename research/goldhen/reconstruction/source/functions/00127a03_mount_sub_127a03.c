/*
 * GoldHEN 2.4b18.14 reconstruction -- mount_sub_127a03
 * address:    0x127a03
 * size:       271 bytes, 50 instructions, 5 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   mount
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// mount_sub_127a03 @ 00127a03
// undefined mount_sub_127a03()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int mount_sub_127a03(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
                undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined8 param_8,
                undefined8 param_9,undefined8 param_10,undefined8 param_11,undefined8 param_12,
                undefined8 param_13,undefined8 param_14)

{
  char in_AL;
  int iVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined4 local_4e0;
  undefined4 local_4dc;
  undefined1 *local_4d8;
  undefined1 *local_4d0;
  undefined8 local_4c8;
  undefined4 local_4c0 [254];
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
  puVar3 = local_4c0;
  local_c0 = param_10;
  local_b8 = param_11;
  local_b0 = param_12;
  local_a8 = param_13;
  local_a0 = param_14;
  for (lVar2 = 0xfe; lVar2 != 0; lVar2 = lVar2 + -1) {
    *puVar3 = 0;
    puVar3 = puVar3 + 1;
  }
  local_4d8 = &stack0x00000008;
  local_4c8 = 0;
  local_4d0 = local_c8;
  local_4e0 = 8;
  local_4dc = 0x30;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._78_8_)(&local_4c8,param_9,&local_4e0);
  iVar1 = (*ram0x0018a8d8)(&local_4c8,0x1ff);
  if (iVar1 == -0x7ffdffef) {
    sub_11c06d(&local_4c8,0x1ff);
  }
  return iVar1;
}

