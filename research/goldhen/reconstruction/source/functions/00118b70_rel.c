/*
 * GoldHEN 2.4b18.14 reconstruction -- rel
 * address:    0x118b70
 * size:       247 bytes, 77 instructions, 10 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .data.rel.ro.local
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// rel @ 00118b70
// undefined rel()


undefined8 rel(long param_1,long param_2,long param_3)

{
  int iVar1;
  undefined8 uVar2;
  uint uVar3;
  ulong uVar4;
  undefined1 local_4d [34];
  byte local_2b;
  
  if (param_2 == 0) {
    return 0;
  }
  uVar4 = 0;
  if (param_3 != 0) {
    do {
      iVar1 = ods_dwc_dfnk_11b5c9(uVar4 + param_2,local_4d);
      if ((local_2b & 0x10) != 0) {
        return 0;
      }
      uVar3 = (int)uVar4 + iVar1;
      uVar4 = (ulong)uVar3;
    } while (uVar3 < 0xe);
    *(long *)(param_1 + 0x18) = param_2;
    *(long *)(param_1 + 0x20) = param_3;
    uVar2 = (*(code *)s__data_rel_ro_local_0018a8f8._8_8_)(param_2,uVar4,7);
    *(ulong *)(param_1 + 0x10) = uVar4 + 0xe;
    iVar1 = (*(code *)s__data_rel_ro_local_0018a8f8._0_8_)
                      (0,uVar4 + 0xe,7,0x1002,0xffffffff,0,param_1 + 8);
    if ((-1 < iVar1) && (*(long *)(param_1 + 8) != 0)) {
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)
                (*(long *)(param_1 + 8),param_2,uVar4,uVar2);
      sub_118af8(param_1,*(long *)(param_1 + 8) + uVar4,param_2 + uVar4);
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(param_2,0x90,uVar4);
      sub_118af8(param_1,param_2,param_3);
      return *(undefined8 *)(param_1 + 8);
    }
  }
  return 0;
}

