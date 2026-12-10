/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_106c2b
 * address:    0x106c2b
 * size:       882 bytes, 112 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_106c2b @ 00106c2b
// undefined sub_106c2b()


undefined4 * sub_106c2b(undefined4 *param_1)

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
  undefined8 local_c4;
  undefined8 local_bc;
  undefined8 local_b4;
  undefined8 local_ac;
  undefined8 local_a4;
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
  local_100 = 0x4ed9ce004ec908;
  local_f8 = 0x64a510006926e0;
  local_f0 = 0x19025f0064a540;
  local_d8 = 0x90c3c031;
  local_c4 = 0xa5cd00039207b;
  local_bc = 0xef2c1000a5cf0;
  local_b4 = 0x472f7300472f67;
  local_ac = 0x472e7e00472e72;
  local_a4 = 0x47341f00473413;
  local_1d8 = 0x63a94e0063a7fc;
  local_1d0 = 0x63bdc90063b0e6;
  local_1c8 = 0x6408180063fbdd;
  local_1c0 = 0x6223dd00624d45;
  local_1b8 = 0x64bade0064ad10;
  local_1b0 = 0x68e6fa0068e4c9;
  local_90 = 0x765620003bf3a4;
  local_88 = 0x450e56000a5c60;
  local_80 = 0x3bc2aa003bc2a1;
  local_78 = 0x636565003bc2b3;
  local_70 = 0x61ed200063657b;
  local_e8 = 0x4ceb;
  local_e0 = 0x1bea40;
  local_60 = 0x2af8d0;
  local_98 = 0x48bf20;
  local_68 = 0x61ec00;
  local_17c = 0x8260;
  local_1a0 = s_scePadReadState_00185e82 + 0xe;
  local_198 = 0xec2282;
  local_180 = 5;
  sub_105fe7(local_190,&DAT_0019a988,5);
  local_178 = 0xecb70000ecb55;
  local_170 = 0x8594b40016b694;
  local_168 = 0xa08094008a85f2;
  local_160 = 0x247e4c0016b6c2;
  local_158 = 0xa080c2008594e2;
  local_150 = 0x3d26af0031b310;
  local_138 = 8;
  sub_105fe7(local_148,&DAT_0019a98e,8);
  local_134 = 0xfb08b9;
  local_130 = 0x604ffd009f15e1;
  local_128 = 0xcf8b600738319;
  local_120 = 0x3bf74000d919e0;
  local_118 = 0x80a6f0003c29f0;
  local_108 = 0x3bf7a700134a90;
  local_58 = 0x8a4300008a430;
  local_50 = 0x132f00008e830;
  local_48 = 0x13e2000014c20;
  local_40 = 0x106d000013310;
  local_38 = 0x1373000013e40;
  local_30 = 0x1426000005800;
  local_28 = 0x22350000137d0;
  local_110 = 0x6dd510;
  local_20 = 0x14300;
  puVar2 = local_1e0;
  puVar3 = param_1;
  for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + (ulong)bVar4 * -2 + 1;
    puVar3 = puVar3 + (ulong)bVar4 * -2 + 1;
  }
  return param_1;
}

