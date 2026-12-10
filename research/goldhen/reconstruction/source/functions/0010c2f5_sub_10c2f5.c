/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10c2f5
 * address:    0x10c2f5
 * size:       911 bytes, 115 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10c2f5 @ 0010c2f5
// undefined sub_10c2f5()


undefined4 * sub_10c2f5(undefined4 *param_1)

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
  local_100 = 0x4ea75e004e9698;
  local_f8 = 0x64fba00069ea80;
  local_f0 = 0x1b7cd80064fbd0;
  local_d8 = 0x90c3c031;
  local_d0 = 0x1b7c73001b7c63;
  local_c8 = 0x2fcebc001b7c93;
  local_c0 = 0x3b3c30003b3c10;
  local_b8 = 0x2bdd97001fcc01;
  local_b0 = 0x2bdca2002bdda3;
  local_a8 = 0x2be243002bdcae;
  local_1d8 = 0x64314e00642ffc;
  local_1d0 = 0x6445c9006438e6;
  local_1c8 = 0x641c3800640ffd;
  local_1c0 = 0x62d1fd006257f5;
  local_1b8 = 0x64e31e0064d550;
  local_1b0 = 0x6a40aa006a3e79;
  local_90 = 0x76c9b000478b94;
  local_88 = 0x30f66003b3ba0;
  local_80 = 0x475afe00475af5;
  local_78 = 0x6392f500475b07;
  local_70 = 0x628fc00063930b;
  local_e8 = 0x4ceb;
  local_e0 = 0x3be790;
  local_a0 = 0x2be24f;
  local_60 = 0xf1b60;
  local_98 = 0x48df40;
  local_68 = 0x628ea0;
  local_17c = 0x82a0;
  local_1a0 = &DAT_0018b3b0;
  local_198 = 0xec8be2;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aa5a,5);
  local_178 = 0xed210000ed1f5;
  local_170 = 0x874c140016f5a4;
  local_168 = 0xa287e4008c4f32;
  local_160 = 0x24e11c0016f5d2;
  local_158 = 0xa2881200874c42;
  local_150 = 0x3de07f00323380;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aa60,8);
  local_134 = 0xfd13f9;
  local_130 = 0x61465d00a11d31;
  local_128 = 0xd22160074d5e9;
  local_120 = 0x3ca34000dafb80;
  local_118 = 0x824980003cd5f0;
  local_108 = 0x3ca3a7001389a0;
  local_58 = 0x8e4300008e430;
  local_50 = 0x134a00008e830;
  local_48 = 0x1401000021530;
  local_40 = 0x770000134c0;
  local_38 = 0x138e000014030;
  local_30 = 0x1445000015270;
  local_28 = 0x1089000013980;
  local_110 = 0x6f0100;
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

