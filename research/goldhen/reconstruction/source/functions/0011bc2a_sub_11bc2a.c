/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11bc2a
 * address:    0x11bc2a
 * size:       124 bytes, 38 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11bc2a @ 0011bc2a
// undefined sub_11bc2a()


undefined1  [16] sub_11bc2a(int *param_1,undefined8 param_2)

{
  undefined4 uVar1;
  undefined8 in_RAX;
  long lVar2;
  ulong uVar3;
  undefined1 auVar4 [16];
  
  uVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(param_2);
  lVar2 = sub_11bbdf(param_2,uVar1);
  uVar3 = ((ulong)(lVar2 * 0x1001) >> 0x16 ^ lVar2 * 0x1001) * 0x11;
  uVar3 = (uVar3 >> 9 ^ uVar3) * 0x401;
  uVar3 = (uVar3 >> 2 ^ uVar3) * 0x81;
  auVar4._0_8_ = (((uVar3 >> 0xc ^ uVar3) >> 3) * 0x9e3779b1) % (ulong)(long)*param_1 & 0xffffffff;
  auVar4._8_8_ = in_RAX;
  return auVar4;
}

