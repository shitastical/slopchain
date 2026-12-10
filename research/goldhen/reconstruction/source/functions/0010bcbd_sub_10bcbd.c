/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10bcbd
 * address:    0x10bcbd
 * size:       911 bytes, 115 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10bcbd @ 0010bcbd
// undefined sub_10bcbd()


undefined4 * sub_10bcbd(undefined4 *param_1)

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
  local_100 = 0x4ea36e004e92a8;
  local_f8 = 0x64f7200069e600;
  local_f0 = 0x1b7ab80064f750;
  local_d8 = 0x90c3c031;
  local_d0 = 0x1b7a53001b7a43;
  local_c8 = 0x2fcb5c001b7a73;
  local_c0 = 0x3b38c0003b38a0;
  local_b8 = 0x2bda97001fc801;
  local_b0 = 0x2bd9a2002bdaa3;
  local_a8 = 0x2bdf43002bd9ae;
  local_1d8 = 0x642cce00642b7c;
  local_1d0 = 0x64414900643466;
  local_1c8 = 0x6417b800640b7d;
  local_1c0 = 0x62cd7d00625375;
  local_1b8 = 0x64de9e0064d0d0;
  local_1b0 = 0x6a3c2a006a39f9;
  local_90 = 0x76c530004787b4;
  local_88 = 0x30f66003b3830;
  local_80 = 0x47571e00475715;
  local_78 = 0x638e7500475727;
  local_70 = 0x628b4000638e8b;
  local_e8 = 0x4ceb;
  local_e0 = 0x3be3c0;
  local_a0 = 0x2bdf4f;
  local_60 = 0xf1b90;
  local_98 = 0x48db60;
  local_68 = 0x628a20;
  local_17c = 0x82a0;
  local_1a0 = &DAT_0018b3b0;
  local_198 = 0xec8be2;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aa4b,5);
  local_178 = 0xed210000ed1f5;
  local_170 = 0x874c140016f5a4;
  local_168 = 0xa287e4008c4f32;
  local_160 = 0x24e11c0016f5d2;
  local_158 = 0xa2881200874c42;
  local_150 = 0x3de07f00323380;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aa51,8);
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

