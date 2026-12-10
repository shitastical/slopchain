/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_113720
 * address:    0x113720
 * size:       1299 bytes, 252 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_113720 @ 00113720
// undefined sub_113720()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_113720(ushort param_1)

{
  long lVar1;
  undefined8 uVar2;
  ulong uVar3;
  uint local_13c;
  uint local_138;
  uint local_134;
  uint local_130;
  uint local_12c;
  uint local_128;
  uint local_124;
  uint local_120;
  uint local_11c;
  uint local_118;
  uint local_114;
  uint local_110;
  uint local_10c;
  uint local_108;
  uint local_104;
  uint local_100;
  uint local_fc;
  uint local_f8;
  uint local_f4;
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
  uint local_bc;
  uint local_b8;
  uint local_b4;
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
  uint local_84;
  uint local_80;
  uint local_7c;
  uint local_78;
  uint local_74;
  uint local_70;
  uint local_6c;
  uint local_68;
  uint local_64;
  uint local_60;
  uint local_5c;
  uint local_58;
  uint local_54;
  uint local_50;
  uint local_4c;
  uint local_48;
  uint local_44;
  uint local_40;
  uint local_3c;
  uint local_38;
  uint local_34;
  uint local_30;
  uint local_2c;
  uint local_28;
  uint local_24;
  uint local_20;
  uint local_1c;
  uint local_18;
  uint local_14;
  uint local_10;
  uint local_c;
  
  ksdk_offsets_dispatch(&local_13c,param_1);
  uVar3 = (ulong)local_13c;
  uVar2 = 1;
  if (local_13c != 0) {
    _DAT_0019c730 = install_sub_113604();
    _DAT_0019c998 = uVar3 + _DAT_0019c730;
    _DAT_0019c990 = (ulong)local_138 + _DAT_0019c730;
    _DAT_0019c988 = (ulong)local_134 + _DAT_0019c730;
    _DAT_0019c980 = (ulong)local_130 + _DAT_0019c730;
    _DAT_0019c978 = (ulong)local_12c + _DAT_0019c730;
    _DAT_0019c970 = (ulong)local_128 + _DAT_0019c730;
    _DAT_0019c968 = (ulong)local_124 + _DAT_0019c730;
    _DAT_0019c960 = (ulong)local_120 + _DAT_0019c730;
    _DAT_0019c958 = (ulong)local_11c + _DAT_0019c730;
    _DAT_0019c950 = (ulong)local_118 + _DAT_0019c730;
    _DAT_0019c948 = (ulong)local_114 + _DAT_0019c730;
    _DAT_0019c940 = (ulong)local_110 + _DAT_0019c730;
    _DAT_0019c938 = (ulong)local_10c + _DAT_0019c730;
    _DAT_0019c930 = (ulong)local_108 + _DAT_0019c730;
    _DAT_0019c928 = (ulong)local_104 + _DAT_0019c730;
    _DAT_0019c920 = (ulong)local_100 + _DAT_0019c730;
    _DAT_0019c918 = (ulong)local_fc + _DAT_0019c730;
    _DAT_0019c910 = (ulong)local_f8 + _DAT_0019c730;
    _DAT_0019c908 = (ulong)local_f4 + _DAT_0019c730;
    _DAT_0019c900 = (ulong)local_f0 + _DAT_0019c730;
    _DAT_0019c8f8 = (ulong)local_ec + _DAT_0019c730;
    _DAT_0019c8f0 = (ulong)local_e8 + _DAT_0019c730;
    _DAT_0019c8e8 = (ulong)local_e4 + _DAT_0019c730;
    _DAT_0019c8e0 = (ulong)local_e0 + _DAT_0019c730;
    _DAT_0019c8d8 = (ulong)local_dc + _DAT_0019c730;
    _DAT_0019c8d0 = (ulong)local_d8 + _DAT_0019c730;
    _DAT_0019c8c8 = (ulong)local_d4 + _DAT_0019c730;
    lVar1 = (ulong)local_d0 + _DAT_0019c730;
    if ((param_1 & 0xfffd) == 0x1f9) {
      lVar1 = _DAT_0019c8b8;
      _DAT_0019c8c0 = (ulong)local_d0 + _DAT_0019c730;
    }
    _DAT_0019c8b8 = lVar1;
    _DAT_0019c8b0 = (ulong)local_cc + _DAT_0019c730;
    _DAT_0019c8a8 = (ulong)local_c8 + _DAT_0019c730;
    _DAT_0019c8a0 = (ulong)local_c4 + _DAT_0019c730;
    _DAT_0019c898 = (ulong)local_c0 + _DAT_0019c730;
    _DAT_0019c890 = (ulong)local_bc + _DAT_0019c730;
    _DAT_0019c888 = (ulong)local_b8 + _DAT_0019c730;
    _DAT_0019c880 = (ulong)local_b4 + _DAT_0019c730;
    _DAT_0019c878 = (ulong)local_b0 + _DAT_0019c730;
    _DAT_0019c870 = (ulong)local_ac + _DAT_0019c730;
    _DAT_0019c868 = (ulong)local_a8 + _DAT_0019c730;
    _DAT_0019c860 = (ulong)local_a4 + _DAT_0019c730;
    _DAT_0019c858 = (ulong)local_a0 + _DAT_0019c730;
    _DAT_0019c850 = (ulong)local_9c + _DAT_0019c730;
    _DAT_0019c848 = (ulong)local_98 + _DAT_0019c730;
    _DAT_0019c840 = (ulong)local_94 + _DAT_0019c730;
    _DAT_0019c838 = (ulong)local_90 + _DAT_0019c730;
    _DAT_0019c830 = (ulong)local_8c + _DAT_0019c730;
    _DAT_0019c828 = (ulong)local_88 + _DAT_0019c730;
    _DAT_0019c820 = (ulong)local_84 + _DAT_0019c730;
    _DAT_0019c818 = (ulong)local_80 + _DAT_0019c730;
    _DAT_0019c810 = (ulong)local_7c + _DAT_0019c730;
    _DAT_0019c808 = (ulong)local_78 + _DAT_0019c730;
    _DAT_0019c800 = (ulong)local_74 + _DAT_0019c730;
    _DAT_0019c7f8 = (ulong)local_70 + _DAT_0019c730;
    _DAT_0019c7f0 = (ulong)local_6c + _DAT_0019c730;
    _DAT_0019c7e8 = (ulong)local_68 + _DAT_0019c730;
    _DAT_0019c7e0 = (ulong)local_64 + _DAT_0019c730;
    _DAT_0019c7d8 = (ulong)local_60 + _DAT_0019c730;
    _DAT_0019c7d0 = (ulong)local_5c + _DAT_0019c730;
    _DAT_0019c7c8 = (ulong)local_58 + _DAT_0019c730;
    _DAT_0019c7c0 = (ulong)local_54 + _DAT_0019c730;
    _DAT_0019c7b8 = (ulong)local_50 + _DAT_0019c730;
    _DAT_0019c7b0 = (ulong)local_4c + _DAT_0019c730;
    _DAT_0019c7a8 = (ulong)local_48 + _DAT_0019c730;
    _DAT_0019c7a0 = (ulong)local_44 + _DAT_0019c730;
    _DAT_0019c798 = (ulong)local_40 + _DAT_0019c730;
    _DAT_0019c790 = (ulong)local_3c + _DAT_0019c730;
    _DAT_0019c788 = (ulong)local_38 + _DAT_0019c730;
    _DAT_0019c780 = (ulong)local_34 + _DAT_0019c730;
    _DAT_0019c778 = (ulong)local_30 + _DAT_0019c730;
    _DAT_0019c770 = (ulong)local_2c + _DAT_0019c730;
    _DAT_0019c768 = (ulong)local_28 + _DAT_0019c730;
    _DAT_0019c760 = (ulong)local_24 + _DAT_0019c730;
    _DAT_0019c758 = (ulong)local_20 + _DAT_0019c730;
    _DAT_0019c750 = (ulong)local_1c + _DAT_0019c730;
    _DAT_0019c748 = (ulong)local_18 + _DAT_0019c730;
    _DAT_0019c740 = (ulong)local_14 + _DAT_0019c730;
    _DAT_0019c738 = (ulong)local_10 + _DAT_0019c730;
    _DAT_0019c730 = _DAT_0019c730 + (ulong)local_c;
    uVar2 = 0;
  }
  return uVar2;
}

