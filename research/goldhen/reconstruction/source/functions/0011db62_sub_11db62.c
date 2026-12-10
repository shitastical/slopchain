/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11db62
 * address:    0x11db62
 * size:       91 bytes, 32 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11db62 @ 0011db62
// undefined sub_11db62()


void sub_11db62(undefined8 param_1,undefined8 param_2,undefined4 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6)

{
  undefined8 uVar1;
  undefined8 in_RAX;
  undefined4 *puVar2;
  
  puVar2 = (undefined4 *)sub_11c085(0x30);
  uVar1 = DAT_0018a948;
  *(undefined8 *)(puVar2 + 2) = param_2;
  *puVar2 = param_3;
  *(undefined1 *)(puVar2 + 4) = 1;
  *(undefined8 *)(puVar2 + 6) = param_5;
  *(undefined8 *)(puVar2 + 8) = param_6;
  *(undefined8 *)(puVar2 + 10) = param_4;
  binloader_sub_11bd1f(uVar1,param_1,puVar2,in_RAX);
  return;
}

