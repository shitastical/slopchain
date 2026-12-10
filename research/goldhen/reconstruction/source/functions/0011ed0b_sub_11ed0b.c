/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11ed0b
 * address:    0x11ed0b
 * size:       95 bytes, 27 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11ed0b @ 0011ed0b
// undefined sub_11ed0b()


void sub_11ed0b(undefined8 param_1,short *param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 *puVar3;
  undefined8 local_10;
  
  local_10 = param_1;
  puVar3 = (undefined4 *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._11_8_)(&local_10);
  if (puVar3 != (undefined4 *)0x0) {
    uVar1 = puVar3[4];
    *param_2 = (short)puVar3[5] + 0x76c;
    param_2[1] = (short)uVar1 + 1;
    param_2[2] = (short)puVar3[3];
    param_2[3] = (short)puVar3[2];
    uVar1 = puVar3[1];
    uVar2 = *puVar3;
    param_2[6] = 0;
    param_2[7] = 0;
    param_2[4] = (short)uVar1;
    param_2[5] = (short)uVar2;
  }
  return;
}

