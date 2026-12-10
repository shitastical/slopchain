/*
 * GoldHEN 2.4b18.14 reconstruction -- shellcore_sce_shell_core_patches
 * address:    0x102a4d
 * size:       1185 bytes, 287 instructions, 49 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('SceShellCore' is referenced only from this function)
 * evidence:   SceShellCore | [GoldHEN] SceShellCore patches installed!

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// shellcore_sce_shell_core_patches @ 00102a4d
// undefined shellcore_sce_shell_core_patches()


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int shellcore_sce_shell_core_patches(void)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  undefined4 local_245;
  undefined1 local_241;
  undefined1 local_240 [8];
  long local_238;
  long local_230 [2];
  undefined8 local_220;
  undefined8 local_218;
  undefined8 local_210;
  undefined8 local_208;
  undefined1 local_200 [112];
  undefined8 local_190;
  undefined8 local_188;
  undefined8 local_180;
  undefined8 local_178;
  uint local_170;
  uint local_16c;
  uint local_154;
  uint local_150;
  uint local_14c;
  uint local_148;
  uint local_144;
  uint local_140;
  uint local_13c;
  uint local_138;
  uint local_134;
  uint local_130;
  uint local_12c;
  uint local_128;
  uint local_124;
  
  uVar1 = install_sub_113620();
  goldhen_offsets_dispatch(local_200,uVar1);
  if ((_DAT_0019c7c0 != (code *)0x0) && (iVar2 = (*_DAT_0019c7c0)(), iVar2 != 0)) {
    return 0;
  }
  local_238 = 0;
  local_230[0] = 0;
  local_245 = 0xc0ffc031;
  local_220 = local_190;
  local_241 = 0x90;
  local_218 = local_188;
  local_210 = local_180;
  local_208 = local_178;
  lVar4 = shellui_sub_103965(s_SceShellCore_0019ad44);
  if (lVar4 != 0) {
    iVar2 = sub_1039ef(lVar4,&local_238,local_230);
    if (iVar2 != 0) goto LAB_00102eca;
    lVar5 = local_238;
    for (lVar6 = 0; local_230[0] != lVar6; lVar6 = lVar6 + 1) {
      if (*(short *)(lVar5 + 0x38) == 5) {
        lVar5 = *(long *)(lVar5 + 0x20);
        lVar6 = 0;
        if (lVar5 != 0) goto LAB_00102bdb;
        break;
      }
      lVar5 = lVar5 + 0x3a;
    }
  }
  iVar2 = -1;
  goto LAB_00102eca;
  while (lVar6 = lVar6 + 1, lVar6 != 8) {
LAB_00102bdb:
    iVar2 = sub_103d36(lVar4,(ulong)*(uint *)((long)&local_220 + lVar6 * 4) + lVar5,5,
                         &DAT_0019ad51,local_240);
    if (iVar2 != 0) goto LAB_00102eca;
  }
  iVar2 = sub_103d36(lVar4,(ulong)local_170 + lVar5,5,&local_245,local_240);
  if ((((((((iVar2 == 0) &&
           (iVar2 = sub_103d36(lVar4,(ulong)local_16c + lVar5,4,&DAT_0019ad57,local_240),
           iVar2 == 0)) &&
          (iVar2 = sub_103d36(lVar4,(ulong)local_154 + lVar5,5,&DAT_0019a980,local_240),
          iVar2 == 0)) &&
         ((iVar2 = sub_103d36(lVar4,(ulong)local_150 + lVar5,1,&DAT_0019a986,local_240),
          iVar2 == 0 &&
          (iVar3 = sub_103d36(lVar4,(ulong)local_14c + lVar5,1,&DAT_0019ad5c,local_240),
          iVar2 = iVar3, iVar3 == 0)))) &&
        ((local_148 == 0 ||
         (iVar2 = sub_103d36(lVar4,(ulong)local_148 + lVar5,5,&DAT_0019ad51,local_240), iVar2 == 0
         )))) && ((local_144 == 0 ||
                  (iVar2 = sub_103d36(lVar4,(ulong)local_144 + lVar5,5,&DAT_0019ad5e,local_240),
                  iVar2 == 0)))) &&
      ((local_140 == 0 ||
       (iVar2 = sub_103d36(lVar4,(ulong)local_140 + lVar5,3,&LAB_0019ad65,local_240), iVar2 == 0))
      )) && (((local_13c == 0 ||
              (iVar2 = sub_103d36(lVar4,(ulong)local_13c + lVar5,4,&DAT_0019ad64,local_240),
              iVar2 == 0)) &&
             ((local_138 == 0 ||
              (iVar2 = sub_103d36(lVar4,(ulong)local_138 + lVar5,4,&DAT_0019ad64,local_240),
              iVar2 == 0)))))) {
    if (local_134 != 0) {
      local_230[1] = 0xc3ffffffffc0c748;
      iVar2 = sub_103d36(lVar4,(ulong)local_134 + lVar5,8,local_230 + 1,local_240);
      if (iVar2 != 0) goto LAB_00102eca;
    }
    if (((((local_130 == 0) ||
          (iVar2 = sub_103d36(lVar4,(ulong)local_130 + lVar5,4,&DAT_0019ad64,local_240),
          iVar2 == 0)) &&
         ((local_12c == 0 ||
          (iVar2 = sub_103d36(lVar4,(ulong)local_12c + lVar5,2,&DAT_0019ad59,local_240),
          iVar2 == 0)))) &&
        ((local_128 == 0 ||
         (iVar2 = sub_103d36(lVar4,(ulong)local_128 + lVar5,1,&DAT_0019ad5c,local_240), iVar2 == 0
         )))) && ((local_124 == 0 ||
                  (iVar2 = sub_103d36(lVar4,lVar5 + (ulong)local_124,1,&DAT_0019ad5c,local_240),
                  iVar2 == 0)))) {
      (*_DAT_0019c990)(s__GoldHEN__SceShellCore_patches_i_0019ad69);
      iVar2 = iVar3;
    }
  }
LAB_00102eca:
  if (local_238 != 0) {
    sub_113eb1();
  }
  return iVar2;
}

