/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e478
 * address:    0x12e478
 * size:       382 bytes, 79 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e478 @ 0012e478
// undefined sub_12e478()


undefined1  [16]
sub_12e478(undefined8 *param_1,undefined8 param_2,undefined8 param_3,uint param_4,ulong param_5)

{
  undefined1 auVar1 [16];
  
  *param_1 = param_2;
  param_1[1] = param_3;
  *(uint *)(param_1 + 2) = param_4;
  *(uint *)((long)param_1 + 0x14) = ((param_4 & 0xfff) + 2) / 3 + 1;
  *(uint *)((long)param_1 + 0x1c) = param_4 >> 0xe & 1;
  *(uint *)(param_1 + 3) = (((int)param_4 >> 2 & 0x3ffU) + 2) / 3 + 1;
  if ((param_4 & 0x8000) == 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)((long)param_1 + 0x292aa,0,0x10000)
    ;
  }
  param_1[6] = (long)param_1 + 0x92ab;
  param_1[7] = (long)param_1 + 0x92aa;
  *(undefined1 *)((long)param_1 + 0x92aa) = 0;
  param_1[8] = (long)param_1 + 0x392aa;
  param_1[9] = (long)param_1 + 0x392aa;
  param_1[4] = 1;
  param_1[5] = 0;
  param_1[10] = 8;
  param_1[0xb] = 0;
  param_1[0xc] = 0;
  param_1[0xd] = 0;
  param_1[0xe] = 0;
  param_1[0xf] = 0;
  param_1[0x10] = 0;
  param_1[0x11] = 0;
  param_1[0x12] = 0;
  param_1[0x13] = 0;
  param_1[0x14] = 0;
  *(undefined4 *)(param_1 + 0x15) = 0;
  param_1[0x16] = 0;
  param_1[0x17] = 0;
  param_1[0x18] = 0;
  if ((param_4 & 0x8000) == 0) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_1 + 0x19,0,0x8101);
  }
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)((long)param_1 + 0x81ca,0,0x240);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)((long)param_1 + 0x840a,0,0x40);
  auVar1._8_8_ = 0;
  auVar1._0_8_ = param_5;
  return auVar1 << 0x40;
}

