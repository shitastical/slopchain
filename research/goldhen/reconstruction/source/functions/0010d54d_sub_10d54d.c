/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10d54d
 * address:    0x10d54d
 * size:       887 bytes, 113 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10d54d @ 0010d54d
// undefined sub_10d54d()


undefined4 * sub_10d54d(undefined4 *param_1)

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
  undefined8 local_1a0;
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
  local_100 = 0x508d5c00507b09;
  local_f8 = 0x66aeb0006a8eb0;
  local_f0 = 0x1d895a0066aee0;
  local_e8 = 0x8b4890000001c7e9;
  local_d8 = 0x90c3c031;
  local_c0 = 0x233c5000233c40;
  local_b8 = 0x3c17f7000ad2e4;
  local_b0 = 0x3c1702003c1803;
  local_a8 = 0x3c1ca3003c170e;
  local_1d8 = 0x65930f006591bc;
  local_1d0 = 0x65a75800659ac6;
  local_1c8 = 0x6615710066092a;
  local_1c0 = 0x64aa3d00646ea5;
  local_1b8 = 0x66a31300669500;
  local_1b0 = 0x6ce141006cdf15;
  local_90 = 0x784120003cece1;
  local_88 = 0x2d265600233bd0;
  local_80 = 0x3cbbe9003cbbe0;
  local_78 = 0x654c75003cbbf2;
  local_70 = 0x63cdb000654c8b;
  local_e0 = 0x41a2d0;
  local_a0 = 0x3c1caf;
  local_60 = 0x394690;
  local_98 = 0x4aa310;
  local_68 = 0x63cc90;
  local_17c = 0x84e0;
  local_1a0 = 0x1a0900;
  local_198 = 0xec8291;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019aa87,5);
  local_178 = 0x10c6ef0010c6d4;
  local_170 = 0x83564200189602;
  local_168 = 0xa12b9200880492;
  local_160 = 0x25410700189630;
  local_158 = 0xa12bc000835670;
  local_150 = 0x3efcf00033943e;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019aa8d,8);
  local_134 = 0xfd2bf1;
  local_130 = 0x606a0d009fb311;
  local_128 = 0xdd2a6007268c9;
  local_120 = 0x3db69000dddd50;
  local_118 = 0x7ea1a0003decc0;
  local_110 = 0x149afd006d3d20;
  local_108 = 0x3db6f800149bf0;
  local_58 = 0x43542000435420;
  local_50 = 0x13a4000435830;
  local_48 = 0x145700001fd20;
  local_40 = 0x1054000013a60;
  local_38 = 0x13e8000014590;
  local_30 = 0x149b00000a0f0;
  local_28 = 0xeac000013f20;
  local_20 = 0x14a50;
  puVar2 = local_1e0;
  puVar3 = param_1;
  for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + (ulong)bVar4 * -2 + 1;
    puVar3 = puVar3 + (ulong)bVar4 * -2 + 1;
  }
  return param_1;
}

