/*
 * GoldHEN 2.4b18.14 reconstruction -- install_fake_self
 * address:    0x100f92
 * size:       441 bytes, 120 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('[GoldHEN] FakeSelf hooks installed!\n' is referenced only from this function)
 * evidence:   [GoldHEN] FakeSelf hooks installed!

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_fake_self @ 00100f92
// undefined install_fake_self()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void install_fake_self(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined2 uVar6;
  long lVar7;
  int iVar8;
  int iVar9;
  undefined1 local_200 [8];
  uint local_1f8;
  uint local_1f4;
  uint local_1f0;
  uint local_1ec;
  uint local_1e8;
  uint local_1e4;
  
  uVar6 = install_sub_113620();
  goldhen_offsets_dispatch(local_200,uVar6);
  lVar7 = install_sub_113604();
  uVar1 = *(undefined8 *)(_DAT_0019c780 + 0x4cb8);
  uVar2 = *(undefined8 *)(_DAT_0019c780 + 0x4808);
  uVar3 = *(undefined8 *)(_DAT_0019c780 + 0x4838);
  uVar4 = *(undefined8 *)(_DAT_0019c780 + 0x4898);
  uVar5 = *(undefined8 *)(_DAT_0019c780 + 0x4868);
  install_sub_105d7a(uVar1,sub_100cac);
  *(undefined1 *)((ulong)local_1f4 + lVar7) = 0xe8;
  iVar8 = (int)lVar7;
  *(uint *)((undefined1 *)((ulong)local_1f4 + lVar7) + 1) = ((-5 - local_1f4) + (int)uVar1) - iVar8;
  install_sub_105d7a(uVar2,sub_100b63);
  *(undefined1 *)((ulong)local_1f0 + lVar7) = 0xe8;
  iVar9 = (int)uVar2;
  *(uint *)((undefined1 *)((ulong)local_1f0 + lVar7) + 1) = ((-5 - local_1f0) + iVar9) - iVar8;
  *(undefined1 *)((ulong)local_1ec + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1ec + lVar7) + 1) = ((-5 - local_1ec) + iVar9) - iVar8;
  install_sub_105d7a(uVar3,sub_100c54);
  *(undefined1 *)((ulong)local_1e8 + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1e8 + lVar7) + 1) = ((-5 - local_1e8) + (int)uVar3) - iVar8;
  install_sub_105d7a(uVar4,&LAB_00100e6f);
  *(undefined1 *)((ulong)local_1e4 + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1e4 + lVar7) + 1) = ((-5 - local_1e4) + (int)uVar4) - iVar8;
  install_sub_105d7a(uVar5,&LAB_00100ada);
  *(undefined1 *)((ulong)local_1f8 + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1f8 + lVar7) + 1) = ((-5 - local_1f8) + (int)uVar5) - iVar8;
                    /* WARNING: Could not recover jumptable at 0x00101145. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_0019c990)(s__GoldHEN__FakeSelf_hooks_install_0019ac76);
  return;
}

