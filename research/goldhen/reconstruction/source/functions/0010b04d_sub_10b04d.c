/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10b04d
 * address:    0x10b04d
 * size:       911 bytes, 115 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10b04d @ 0010b04d
// undefined sub_10b04d()


undefined4 * sub_10b04d(undefined4 *param_1)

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
  local_100 = 0x4e9cbe004e8bf8;
  local_f8 = 0x64f0600069df40;
  local_f0 = 0x1b77780064f090;
  local_d8 = 0x90c3c031;
  local_d0 = 0x1b7713001b7703;
  local_c8 = 0x2fc4ac001b7733;
  local_c0 = 0x3b3210003b31f0;
  local_b8 = 0x2bd747001fc4c1;
  local_b0 = 0x2bd652002bd753;
  local_a8 = 0x2bdbf3002bd65e;
  local_1d8 = 0x64260e006424bc;
  local_1d0 = 0x643a8900642da6;
  local_1c8 = 0x6410f8006404bd;
  local_1c0 = 0x62c6bd00624cb5;
  local_1b8 = 0x64d7de0064ca10;
  local_1b0 = 0x6a356a006a3339;
  local_90 = 0x76be7000478104;
  local_88 = 0x30f66003b3180;
  local_80 = 0x47506e00475065;
  local_78 = 0x6387b500475077;
  local_70 = 0x628480006387cb;
  local_e8 = 0x4ceb;
  local_e0 = 0x3bdd10;
  local_a0 = 0x2bdbff;
  local_60 = 0xf1b50;
  local_98 = 0x48d4b0;
  local_68 = 0x628360;
  local_17c = 0x82a0;
  local_1a0 = &DAT_0018b3b0;
  local_198 = 0xec8902;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aa2d,5);
  local_178 = 0xed210000ed1f5;
  local_170 = 0x874c140016f5a4;
  local_168 = 0xa287e4008c4f32;
  local_160 = 0x24e11c0016f5d2;
  local_158 = 0xa2881200874c42;
  local_150 = 0x3de07f00323380;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aa33,8);
  local_134 = 0xfd13f9;
  local_130 = 0x61465d00a11d31;
  local_128 = 0xd22160074d5e9;
  local_120 = 0x3ca34000dafb80;
  local_118 = 0x824980003cd5f0;
  local_108 = 0x3ca3a7001389a0;
  local_58 = 0x8e4300008e430;
  local_50 = 0x134a00008e830;
  local_48 = 0x1401000008a80;
  local_40 = 0x38b0000134c0;
  local_38 = 0x138e000014030;
  local_30 = 0x1445000016460;
  local_28 = 0x24fd000013980;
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

