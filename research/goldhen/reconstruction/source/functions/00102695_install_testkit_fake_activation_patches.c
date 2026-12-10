/*
 * GoldHEN 2.4b18.14 reconstruction -- install_testkit_fake_activation_patches
 * address:    0x102695
 * size:       952 bytes, 207 instructions, 27 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('[GoldHEN] Testkit fake activation installed!\n' is referenced only from this function)
 * evidence:   [GoldHEN] Testkit fake activation installed!
 | [GoldHEN] Kernel patches installed!

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_testkit_fake_activation_patches @ 00102695
// undefined install_testkit_fake_activation_patches()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void install_testkit_fake_activation_patches(void)

{
  code *pcVar1;
  ushort uVar2;
  int iVar3;
  long lVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  ulong uVar7;
  undefined1 local_200 [224];
  uint local_120;
  uint local_11c;
  uint local_118;
  uint local_114;
  uint local_110;
  uint local_10c;
  undefined8 local_108;
  uint local_100;
  undefined4 local_f8;
  uint local_f0;
  uint local_ec;
  uint local_e8;
  uint local_e4;
  uint local_e0;
  uint local_dc;
  uint local_d8;
  uint local_d4;
  uint local_d0;
  uint local_cc;
  uint local_c8;
  uint local_c4;
  uint local_c0;
  uint local_b0;
  uint local_ac;
  uint local_a8;
  uint local_a4;
  uint local_a0;
  uint local_9c;
  uint local_98;
  uint local_94;
  uint local_90;
  uint local_8c;
  uint local_88;
  
  uVar2 = install_sub_113620();
  goldhen_offsets_dispatch(local_200);
  lVar4 = install_sub_113604();
  uVar7 = (ulong)local_10c;
  *(undefined4 *)((ulong)local_120 + lVar4) = 0;
  *(undefined4 *)((ulong)local_11c + lVar4) = 0;
  *(undefined4 *)((ulong)local_118 + lVar4) = 0x90c3c031;
  *(undefined4 *)((ulong)local_114 + lVar4) = 0x90c301b0;
  *(undefined4 *)((ulong)local_110 + lVar4) = 0x90c301b0;
  if ((ushort)(uVar2 - 0x1f9) < 0xfb) {
    *(undefined8 *)(uVar7 + lVar4) = local_108;
    if (local_100 == 0) goto LAB_0010287e;
LAB_001027ce:
    *(undefined4 *)((ulong)local_100 + lVar4) = local_f8;
LAB_00102859:
    if (uVar2 < 800) goto LAB_0010287e;
  }
  else {
    if (0xc9 < (ushort)(uVar2 - 800)) {
      if ((ushort)(uVar2 - 0x41a) < 0x161) {
        *(int *)(uVar7 + lVar4) = (int)local_108;
        puVar6 = (undefined1 *)((ulong)local_f0 + lVar4);
        *puVar6 = 0x90;
        puVar6[1] = 0x90;
        puVar5 = (undefined1 *)((ulong)local_ec + lVar4);
        puVar6[2] = 0x90;
        puVar6[3] = 0x90;
        puVar6[4] = 0x90;
        puVar6[5] = 0x90;
        *puVar5 = 0x90;
        puVar5[1] = 0x90;
        puVar5[2] = 0x90;
        puVar5[3] = 0x90;
        puVar5[4] = 0x90;
        puVar5[5] = 0x90;
        *(undefined1 *)((ulong)local_e8 + lVar4) = 0x90;
        ((undefined1 *)((ulong)local_e8 + lVar4))[1] = 0xe9;
        goto LAB_00102a3f;
      }
      if (local_100 != 0) goto LAB_001027ce;
      goto LAB_00102859;
    }
    *(short *)(uVar7 + lVar4) = (short)local_108;
LAB_00102a3f:
    if (local_100 != 0) goto LAB_001027ce;
  }
  puVar5 = (undefined1 *)((ulong)local_e4 + lVar4);
  *puVar5 = 0x90;
  puVar5[1] = 0x90;
  puVar5[2] = 0x90;
  puVar5[3] = 0x90;
  puVar5[4] = 0x90;
  puVar5[5] = 0x90;
LAB_0010287e:
  *(undefined4 *)((ulong)local_e0 + lVar4) = 0x90c301b0;
  *(undefined4 *)((ulong)local_dc + lVar4) = 0x90c301b0;
  puVar5 = (undefined1 *)((ulong)local_d8 + lVar4);
  *puVar5 = 0x31;
  puVar5[1] = 0xc0;
  puVar5[2] = 0xeb;
  puVar5[3] = 1;
  *(undefined2 *)((ulong)local_d4 + lVar4) = 0x9090;
  if (0x29e < uVar2) {
    *(undefined2 *)((ulong)local_d0 + lVar4) = 0x9090;
    *(undefined1 *)((undefined2 *)((ulong)local_d0 + lVar4) + 1) = 0x90;
  }
  *(undefined2 *)((ulong)local_cc + lVar4) = 0x9090;
  if (0x29e < uVar2) {
    *(undefined2 *)((ulong)local_c8 + lVar4) = 0x9090;
    *(undefined1 *)((undefined2 *)((ulong)local_c8 + lVar4) + 1) = 0x90;
  }
  *(undefined2 *)((ulong)local_c4 + lVar4) = 0x9090;
  if (0x29e < uVar2) {
    *(undefined2 *)((ulong)local_c0 + lVar4) = 0x9090;
    *(undefined1 *)((undefined2 *)((ulong)local_c0 + lVar4) + 1) = 0x90;
  }
  if ((ushort)(uVar2 - 0x29f) < 2) {
    *(undefined1 *)((ulong)local_b0 + lVar4) = 0xeb;
  }
  else {
    *(undefined2 *)((ulong)local_b0 + lVar4) = 0x9090;
  }
  *(undefined1 *)((ulong)local_ac + lVar4) = 0xc3;
  *(undefined4 *)((ulong)local_a8 + lVar4) = 0x90c301b0;
  *(undefined1 *)((ulong)local_a4 + lVar4) = 0x40;
  install_sub_105d7a((ulong)local_8c + lVar4,&LAB_00102684);
  install_sub_105d7a((ulong)local_88 + lVar4,&LAB_00102684);
  pcVar1 = _DAT_0019c7c0;
  *(undefined2 *)((ulong)local_a0 + lVar4) = 0x9090;
  *(undefined2 *)((ulong)local_9c + lVar4) = 0x9090;
  *(undefined2 *)((ulong)local_98 + lVar4) = 0x9090;
  if ((((pcVar1 != (code *)0x0) && (iVar3 = (*pcVar1)(), iVar3 != 0)) &&
      (_DAT_0019c7b8 != (code *)0x0 && local_94 != 0)) && (local_90 != 0)) {
    *(undefined1 *)((ulong)local_94 + lVar4) = 0;
    *(undefined1 *)((ulong)local_90 + lVar4) = 0x94;
    (*_DAT_0019c7b8)(0);
    (*_DAT_0019c990)(s__GoldHEN__Testkit_fake_activatio_0019acf1);
  }
                    /* WARNING: Could not recover jumptable at 0x00102a39. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_0019c990)(s__GoldHEN__Kernel_patches_install_0019ad1f);
  return;
}

