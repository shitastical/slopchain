/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10a3dd
 * address:    0x10a3dd
 * size:       911 bytes, 115 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10a3dd @ 0010a3dd
// undefined sub_10a3dd()


undefined4 * sub_10a3dd(undefined4 *param_1)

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
  local_100 = 0x4e986e004e87a8;
  local_f8 = 0x64ec200069db00;
  local_f0 = 0x1b77580064ec50;
  local_d8 = 0x90c3c031;
  local_d0 = 0x1b76f3001b76e3;
  local_c8 = 0x2fc14c001b7713;
  local_c0 = 0x3b2dc0003b2da0;
  local_b8 = 0x2bd727001fc4a1;
  local_b0 = 0x2bd632002bd733;
  local_a8 = 0x2bdbd3002bd63e;
  local_1d8 = 0x6421ce0064207c;
  local_1d0 = 0x64364900642966;
  local_1c8 = 0x640cb80064007d;
  local_1c0 = 0x62c27d00624875;
  local_1b8 = 0x64d39e0064c5d0;
  local_1b0 = 0x6a312a006a2ef9;
  local_90 = 0x76ba3000477cb4;
  local_88 = 0x30f66003b2d30;
  local_80 = 0x474c1e00474c15;
  local_78 = 0x63837500474c27;
  local_70 = 0x6280400063838b;
  local_e8 = 0x4ceb;
  local_e0 = 0x3bd8c0;
  local_a0 = 0x2bdbdf;
  local_60 = 0xf1b50;
  local_98 = 0x48d060;
  local_68 = 0x627f20;
  local_17c = 0x82a0;
  local_1a0 = &DAT_0018b3b0;
  local_198 = 0xec8902;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aa0f,5);
  local_178 = 0xed210000ed1f5;
  local_170 = 0x8746740016f5a4;
  local_168 = 0xa28244008c4992;
  local_160 = 0x24e11c0016f5d2;
  local_158 = 0xa28272008746a2;
  local_150 = 0x3de07f00323380;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aa15,8);
  local_134 = 0xfd0e59;
  local_130 = 0x61465d00a11791;
  local_128 = 0xd22160074d0c9;
  local_120 = 0x3ca34000daf5e0;
  local_118 = 0x8243e0003cd5f0;
  local_108 = 0x3ca3a7001389a0;
  local_58 = 0x8e4300008e430;
  local_50 = 0x134a00008e830;
  local_48 = 0x140100000fec0;
  local_40 = 0x15f40000134c0;
  local_38 = 0x138e000014030;
  local_30 = 0x1445000029f30;
  local_28 = 0x2797000013980;
  local_110 = 0x6efd00;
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

