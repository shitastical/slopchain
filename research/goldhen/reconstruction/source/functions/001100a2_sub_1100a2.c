/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1100a2
 * address:    0x1100a2
 * size:       917 bytes, 116 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1100a2 @ 001100a2
// undefined sub_1100a2()


undefined4 * sub_1100a2(undefined4 *param_1)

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
  local_100 = 0x4e584c004e45d8;
  local_f8 = 0x64df0000681dd0;
  local_f0 = 0x31953f0064df30;
  local_d8 = 0x90c3c031;
  local_d0 = 0x3192d3003192c3;
  local_c8 = 0x3ec68b003192f3;
  local_c0 = 0x1d57a0001d5780;
  local_b8 = 0x25e407000fed61;
  local_b0 = 0x25e3120025e413;
  local_a8 = 0x25e8b30025e31e;
  local_1d8 = 0x63ba0e0063b8bc;
  local_1d0 = 0x63ce890063c1a6;
  local_1c8 = 0x6401d80063f59d;
  local_1c0 = 0x61f40d00628055;
  local_1b8 = 0x64d35e0064c590;
  local_1b0 = 0x68d73a0068d509;
  local_90 = 0x766df0002856f4;
  local_88 = 0x1b0b6001d5710;
  local_80 = 0x2825fa002825f1;
  local_78 = 0x636c5500282603;
  local_70 = 0x62d71000636c6b;
  local_e8 = 0x4ceb;
  local_e0 = 0x951c0;
  local_a0 = 0x25e8bf;
  local_60 = 0x1dc290;
  local_98 = 0x48da70;
  local_68 = 0x62d5f0;
  local_17c = 0x82f0;
  local_1a0 = &DAT_00187300;
  local_198 = 0xedb6b1;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aaf0,5);
  local_178 = 0x10c4e60010c4cb;
  local_170 = 0x84d08000168d20;
  local_168 = 0xa236a00089c1e2;
  local_160 = 0x24297800168d4a;
  local_158 = 0xa236ca0084d0aa;
  local_150 = 0x3d1a2f0031c503;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aaf6,8);
  local_134 = 0xfc62b1;
  local_130 = 0x60761d00a0c681;
  local_128 = 0xcf3f60072d669;
  local_120 = 0x3c028000da7540;
  local_118 = 0x7fa7a0003c2970;
  local_110 = 0x133480006da030;
  local_108 = 0x3c02e700133570;
  local_58 = 0x8d4200008d420;
  local_50 = 0x135d00008d830;
  local_48 = 0x141000001f920;
  local_40 = 0x10270000135f0;
  local_38 = 0x13a1000014120;
  local_30 = 0x1454000009f60;
  local_28 = 0xe85000013ab0;
  local_20 = 0x145e0;
  puVar2 = local_1e0;
  puVar3 = param_1;
  for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + (ulong)bVar4 * -2 + 1;
    puVar3 = puVar3 + (ulong)bVar4 * -2 + 1;
  }
  return param_1;
}

