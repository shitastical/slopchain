/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12ce37
 * address:    0x12ce37
 * size:       88 bytes, 31 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12ce37 @ 0012ce37
// undefined sub_12ce37()


void sub_12ce37(undefined8 param_1,short *param_2,short *param_3)

{
  int iVar1;
  int *piVar2;
  undefined8 local_20 [2];
  
  local_20[0] = param_1;
  piVar2 = (int *)(*(code *)s__text__ZN12Game_Overlay22Update__0018a50d._11_8_)(local_20);
  iVar1 = piVar2[4];
  *param_2 = (short)(piVar2[2] << 0xb) + (short)(piVar2[1] << 5) + (short)(*piVar2 >> 1);
  *param_3 = ((short)piVar2[5] + -0x50) * 0x200 + ((short)iVar1 + 1) * 0x20 + (short)piVar2[3];
  return;
}

