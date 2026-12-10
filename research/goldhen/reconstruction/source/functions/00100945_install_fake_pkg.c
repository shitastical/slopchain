/*
 * GoldHEN 2.4b18.14 reconstruction -- install_fake_pkg
 * address:    0x100945
 * size:       405 bytes, 109 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('[GoldHEN] FakePKG hooks installed!\n' is referenced only from this function)
 * evidence:   [GoldHEN] FakePKG hooks installed!

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_fake_pkg @ 00100945
// undefined install_fake_pkg()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void install_fake_pkg(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined2 uVar6;
  long lVar7;
  int iVar8;
  undefined1 local_200 [32];
  uint local_1e0;
  uint local_1dc;
  uint local_1d8;
  uint local_1d4;
  uint local_1d0;
  
  uVar6 = install_sub_113620();
  goldhen_offsets_dispatch(local_200,uVar6);
  lVar7 = install_sub_113604();
  uVar1 = *(undefined8 *)(_DAT_0019c780 + 0x48c8);
  uVar2 = *(undefined8 *)(_DAT_0019c780 + 0x48f8);
  uVar3 = *(undefined8 *)(_DAT_0019c780 + 0x49e8);
  uVar4 = *(undefined8 *)(_DAT_0019c780 + 0x4ce8);
  uVar5 = *(undefined8 *)(_DAT_0019c780 + 0x4d18);
  install_sub_105d7a(uVar1,&LAB_001008f4);
  *(undefined1 *)((ulong)local_1d8 + lVar7) = 0xe8;
  iVar8 = (int)lVar7;
  *(uint *)((undefined1 *)((ulong)local_1d8 + lVar7) + 1) = ((-5 - local_1d8) + (int)uVar1) - iVar8;
  install_sub_105d7a(uVar2,sub_100863);
  *(undefined1 *)((ulong)local_1d4 + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1d4 + lVar7) + 1) = ((-5 - local_1d4) + (int)uVar2) - iVar8;
  install_sub_105d7a(uVar3,&LAB_001006f0);
  *(undefined1 *)((ulong)local_1e0 + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1e0 + lVar7) + 1) = ((-5 - local_1e0) + (int)uVar3) - iVar8;
  install_sub_105d7a(uVar4,&LAB_00100749);
  *(undefined1 *)((ulong)local_1dc + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1dc + lVar7) + 1) = ((-5 - local_1dc) + (int)uVar4) - iVar8;
  install_sub_105d7a(uVar5,&LAB_001003a1);
  *(undefined1 *)((ulong)local_1d0 + lVar7) = 0xe8;
  *(uint *)((undefined1 *)((ulong)local_1d0 + lVar7) + 1) = ((-5 - local_1d0) + (int)uVar5) - iVar8;
                    /* WARNING: Could not recover jumptable at 0x00100ad4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_0019c990)(s__GoldHEN__FakePKG_hooks_installe_0019ac46);
  return;
}

