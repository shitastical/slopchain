/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12c0a8
 * address:    0x12c0a8
 * size:       202 bytes, 58 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12c0a8 @ 0012c0a8
// undefined sub_12c0a8()


undefined8
sub_12c0a8(undefined4 *param_1,undefined2 param_2,undefined2 param_3,ulong param_4,ulong param_5,
            undefined4 param_6,short param_7,undefined2 param_8,undefined2 param_9,
            undefined2 param_10)

{
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_1,0,0x1e);
  *(undefined4 *)((long)param_1 + 0xe) = param_6;
  *(undefined2 *)((long)param_1 + 0x1a) = param_2;
  *(undefined2 *)(param_1 + 7) = param_3;
  *param_1 = 0x4034b50;
  *(undefined1 *)((long)param_1 + 5) = 0;
  *(undefined2 *)((long)param_1 + 6) = param_8;
  *(short *)(param_1 + 2) = param_7;
  *(byte *)(param_1 + 1) = -(param_7 != 0) & 0x14;
  *(undefined2 *)((long)param_1 + 10) = param_9;
  if (0xffffffff < param_5) {
    param_5 = 0xffffffff;
  }
  if (0xffffffff < param_4) {
    param_4 = 0xffffffff;
  }
  *(int *)((long)param_1 + 0x12) = (int)param_5;
  *(int *)((long)param_1 + 0x16) = (int)param_4;
  *(undefined2 *)(param_1 + 3) = param_10;
  return 1;
}

