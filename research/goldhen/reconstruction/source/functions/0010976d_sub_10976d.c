/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10976d
 * address:    0x10976d
 * size:       911 bytes, 115 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10976d @ 0010976d
// undefined sub_10976d()


undefined4 * sub_10976d(undefined4 *param_1)

{
  long lVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 local_1e0 [2];
  undefined8 local_1d8;
  undefined8 local_1d0;
  undefined8 local_1c8;
  undefined8 local_1c0;
  undefined8 local_1b8;
  undefined8 local_1b0;
  undefined *local_1a0;
  undefined8 local_198;
  undefined1 local_190 [16];
  undefined1 local_180;
  undefined4 local_17c;
  undefined8 local_178;
  undefined8 local_170;
  undefined8 local_168;
  undefined8 local_160;
  undefined8 local_158;
  undefined8 local_150;
  undefined1 local_148 [16];
  undefined1 local_138;
  undefined4 local_134;
  undefined8 local_130;
  undefined8 local_128;
  undefined8 local_120;
  undefined8 local_118;
  undefined8 local_110;
  undefined8 local_108;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined4 local_e0;
  undefined8 local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined4 local_a0;
  undefined8 local_98;
  undefined8 local_90;
  undefined8 local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined4 local_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  undefined8 local_28;
  undefined4 local_20;
  
  bVar4 = 0;
  local_100 = 0x4e980e004e8748;
  local_f8 = 0x64eb300069d9a0;
  local_f0 = 0x1b77180064eb60;
  local_d8 = 0x90c3c031;
  local_d0 = 0x1b76b3001b76a3;
  local_c8 = 0x2fc0ec001b76d3;
  local_c0 = 0x3b2d60003b2d40;
  local_b8 = 0x2bd6c7001fc441;
  local_b0 = 0x2bd5d2002bd6d3;
  local_a8 = 0x2bdb73002bd5de;
  local_1d8 = 0x6420de00641f8c;
  local_1d0 = 0x64355900642876;
  local_1c8 = 0x640bc80063ff8d;
  local_1c0 = 0x62c1ed006247e5;
  local_1b8 = 0x64d2ae0064c4e0;
  local_1b0 = 0x6a2fca006a2d99;
  local_90 = 0x76b7f000477c54;
  local_88 = 0x30f66003b2cd0;
  local_80 = 0x474bbe00474bb5;
  local_78 = 0x6382e500474bc7;
  local_70 = 0x627fb0006382fb;
  local_e8 = 0x13ae9;
  local_e0 = 0x3bd860;
  local_a0 = 0x2bdb7f;
  local_60 = 0xf1b50;
  local_98 = 0x48d000;
  local_68 = 0x627e90;
  local_17c = 0x82a0;
  local_1a0 = &DAT_0018b310;
  local_198 = 0xec7012;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019a9f1,5);
  local_178 = 0xed210000ed1f5;
  local_170 = 0x8737540016f5a4;
  local_168 = 0xa27304008c3a52;
  local_160 = 0x24e14c0016f5d2;
  local_158 = 0xa2733200873782;
  local_150 = 0x3de23f003233b0;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019a9f7,8);
  local_134 = 0xfcfdf9;
  local_130 = 0x61475d00a10851;
  local_128 = 0xd22160074ccc9;
  local_120 = 0x3ca50000dae610;
  local_118 = 0x8238f0003cd7b0;
  local_108 = 0x3ca567001389a0;
  local_58 = 0x8e4300008e430;
  local_50 = 0x134a00008e830;
  local_48 = 0x1401000007a00;
  local_40 = 0xeda0000134c0;
  local_38 = 0x138e000014030;
  local_30 = 0x1445000009700;
  local_28 = 0xa62000013980;
  local_110 = 0x6ef9e0;
  local_20 = 0x144f0;
  puVar2 = local_1e0;
  puVar3 = param_1;
  for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + (ulong)bVar4 * -2 + 1;
    puVar3 = puVar3 + (ulong)bVar4 * -2 + 1;
  }
  return param_1;
}

