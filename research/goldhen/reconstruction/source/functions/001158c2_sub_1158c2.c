/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1158c2
 * address:    0x1158c2
 * size:       93 bytes, 29 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1158c2 @ 001158c2
// undefined sub_1158c2()


undefined1  [16] sub_1158c2(long param_1,long param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  undefined8 unaff_R12;
  undefined7 uVar3;
  ulong uVar2;
  undefined1 auVar4 [16];
  
  uVar3 = (undefined7)((ulong)unaff_R12 >> 8);
  uVar2 = CONCAT71(uVar3,param_1 == 0 || param_2 == 0);
  if (param_1 == 0 || param_2 == 0) {
    *(undefined1 *)(param_1 + 0x100) = 0xff;
    uVar2 = 0;
  }
  else if (*(char *)(param_1 + 0x110) != '\0') {
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)(param_1,param_2,0x100);
    if (iVar1 == 0) {
      uVar2 = CONCAT71(uVar3,1);
      *(char *)(param_1 + 0x100) = s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31];
      sub_114d8a();
    }
  }
  auVar4._0_8_ = uVar2 & 0xffffffff;
  auVar4._8_8_ = param_4;
  return auVar4;
}

