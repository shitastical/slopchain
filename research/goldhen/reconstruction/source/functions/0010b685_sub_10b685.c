/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10b685
 * address:    0x10b685
 * size:       911 bytes, 115 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10b685 @ 0010b685
// undefined sub_10b685()


undefined4 * sub_10b685(undefined4 *param_1)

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
  local_100 = 0x4ea0be004e8ff8;
  local_f8 = 0x64f4600069e340;
  local_f0 = 0x1b78180064f490;
  local_d8 = 0x90c3c031;
  local_d0 = 0x1b77b3001b77a3;
  local_c8 = 0x2fc8ac001b77d3;
  local_c0 = 0x3b3610003b35f0;
  local_b8 = 0x2bd7e7001fc561;
  local_b0 = 0x2bd6f2002bd7f3;
  local_a8 = 0x2bdc93002bd6fe;
  local_1d8 = 0x642a0e006428bc;
  local_1d0 = 0x643e89006431a6;
  local_1c8 = 0x6414f8006408bd;
  local_1c0 = 0x62cabd006250b5;
  local_1b8 = 0x64dbde0064ce10;
  local_1b0 = 0x6a396a006a3739;
  local_90 = 0x76c27000478504;
  local_88 = 0x30f66003b3580;
  local_80 = 0x47546e00475465;
  local_78 = 0x638bb500475477;
  local_70 = 0x62888000638bcb;
  local_e8 = 0x4ceb;
  local_e0 = 0x3be110;
  local_a0 = 0x2bdc9f;
  local_60 = 0xf1b90;
  local_98 = 0x48d8b0;
  local_68 = 0x628760;
  local_17c = 0x82a0;
  local_1a0 = &DAT_0018b3b0;
  local_198 = 0xec8902;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aa3c,5);
  local_178 = 0xed210000ed1f5;
  local_170 = 0x874c140016f5a4;
  local_168 = 0xa287e4008c4f32;
  local_160 = 0x24e11c0016f5d2;
  local_158 = 0xa2881200874c42;
  local_150 = 0x3de07f00323380;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aa42,8);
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

