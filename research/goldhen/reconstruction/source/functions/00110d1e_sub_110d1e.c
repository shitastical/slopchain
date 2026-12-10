/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_110d1e
 * address:    0x110d1e
 * size:       917 bytes, 116 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_110d1e @ 00110d1e
// undefined sub_110d1e()


undefined4 * sub_110d1e(undefined4 *param_1)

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
  char *local_1a0;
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
  local_100 = 0x4eb36c004ea0f8;
  local_f8 = 0x64dc6000683f40;
  local_f0 = 0x17c2f0064dc90;
  local_d8 = 0x90c3c031;
  local_d0 = 0x179c3000179b3;
  local_c8 = 0x14d6db000179e3;
  local_c0 = 0x29367000293650;
  local_b8 = 0x3a433700084411;
  local_b0 = 0x3a4242003a4343;
  local_a8 = 0x3a47e3003a424e;
  local_1d8 = 0x64258e0064243c;
  local_1d0 = 0x643a0900642d26;
  local_1c8 = 0x641338006406fd;
  local_1c0 = 0x621ebd0062ef35;
  local_1b8 = 0x64d0be0064c2f0;
  local_1b0 = 0x6a095a006a0729;
  local_90 = 0x76ceb000215154;
  local_88 = 0x164e36002935e0;
  local_80 = 0x21205a00212051;
  local_78 = 0x6380f500212063;
  local_70 = 0x624b300063810b;
  local_e8 = 0x4ceb;
  local_e0 = 0x3ad040;
  local_a0 = 0x3a47ef;
  local_60 = 0xb3970;
  local_98 = 0x48d550;
  local_68 = 0x624a10;
  local_17c = 0x8380;
  local_1a0 = s_createOfflinePanel_001888b3 + 0xd;
  local_198 = 0xeda401;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019ab0e,5);
  local_178 = 0xfc5e6000fc5cb;
  local_170 = 0x84f5c00016c3d0;
  local_168 = 0xa15ca00089e982;
  local_160 = 0x2471080016c3fa;
  local_158 = 0xa15cca0084f5ea;
  local_150 = 0x3d3adf00320713;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019ab14,8);
  local_134 = 0xfbc371;
  local_130 = 0x607cad009febb1;
  local_128 = 0xcfca60072fa49;
  local_120 = 0x3c1df000d9b8b0;
  local_118 = 0x7fdd80003c44c0;
  local_110 = 0x136e60006dc0b0;
  local_108 = 0x3c1e5700136f50;
  local_58 = 0x8943000089430;
  local_50 = 0x136600008d830;
  local_48 = 0x1419000018d50;
  local_40 = 0x86c000013680;
  local_38 = 0x13aa0000141b0;
  local_30 = 0x145d0000286b0;
  local_28 = 0x26a1000013b40;
  local_20 = 0x14670;
  puVar2 = local_1e0;
  puVar3 = param_1;
  for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + (ulong)bVar4 * -2 + 1;
    puVar3 = puVar3 + (ulong)bVar4 * -2 + 1;
  }
  return param_1;
}

