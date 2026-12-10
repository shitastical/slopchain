/*
 * GoldHEN 2.4b18.14 reconstruction -- crypto_decrypt_mtproc
 * address:    0x18d304
 * size:       1359 bytes, 188 instructions, 4 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('DECRYPT' is referenced only from this function)
 * evidence:   DECRYPT | MTPROC
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// crypto_decrypt_mtproc @ 0018d304
// undefined crypto_decrypt_mtproc()


undefined8 crypto_decrypt_mtproc(void)

{
  undefined8 uVar1;
  long lVar2;
  code **ppcVar3;
  code *local_368 [2];
  undefined4 local_358;
  undefined *local_350;
  undefined1 *local_348;
  undefined *local_338;
  code *local_330;
  undefined4 local_328;
  undefined *local_320;
  code *local_318;
  undefined4 local_310;
  undefined *local_308;
  code *local_300;
  undefined *local_2f0;
  code *local_2e8;
  undefined4 local_2e0;
  undefined *local_2d8;
  code *local_2d0;
  undefined4 local_2c8;
  undefined *local_2c0;
  code *local_2b8;
  undefined4 local_2b0;
  undefined *local_2a8;
  code *local_2a0;
  undefined4 local_298;
  undefined *local_290;
  undefined1 *local_288;
  undefined4 local_280;
  undefined *local_278;
  undefined1 *local_270;
  undefined4 local_268;
  undefined *local_260;
  code *local_258;
  undefined4 local_250;
  undefined *local_248;
  undefined1 *local_240;
  undefined *local_230;
  code *local_228;
  undefined4 local_220;
  undefined *local_218;
  undefined1 *local_210;
  undefined4 local_208;
  undefined *local_200;
  code *local_1f8;
  undefined *local_1e8;
  undefined1 *local_1e0;
  undefined4 local_1d8;
  undefined *local_1d0;
  code *local_1c8;
  undefined *local_1b8;
  undefined1 *local_1b0;
  undefined *local_1a0;
  code *local_198;
  undefined4 local_190;
  undefined *local_188;
  code *local_180;
  undefined4 local_178;
  undefined *local_170;
  code *local_168;
  undefined4 local_160;
  undefined *local_158;
  code *local_150;
  undefined4 local_148;
  undefined *local_140;
  code *local_138;
  undefined4 local_130;
  undefined *local_128;
  code *local_120;
  undefined4 local_118;
  undefined *local_110;
  code *local_108;
  undefined4 local_100;
  undefined *local_f8;
  undefined1 *local_f0;
  undefined4 local_e8;
  undefined *local_e0;
  undefined1 *local_d8;
  undefined *local_c8;
  undefined *local_c0;
  undefined4 local_b8;
  undefined *local_b0;
  undefined1 *local_a8;
  undefined4 local_a0;
  char *local_98;
  code *local_90;
  char *local_80;
  code *local_78;
  undefined *local_68;
  undefined1 *local_60;
  undefined *local_50;
  undefined1 *local_48;
  undefined *local_38;
  code *local_30;
  undefined4 local_28;
  
  ppcVar3 = local_368;
  for (lVar2 = 0x6c; lVar2 != 0; lVar2 = lVar2 + -1) {
    *ppcVar3 = (code *)0x0;
    ppcVar3 = ppcVar3 + 1;
  }
  local_358 = 1;
  local_368[0] = (code *)&DAT_00192f9e;
  local_368[1] = action_name_allowed_191274;
  local_350 = &DAT_00192fa3;
  local_348 = &LAB_0018edb4;
  local_338 = &DAT_00192fa8;
  local_330 = action_18eb14;
  local_320 = &DAT_00192fac;
  local_318 = action_1901d4;
  local_308 = &DAT_00192fb1;
  local_300 = extensions_mdtm_mlst_unique;
  local_2f0 = &DAT_00192fb6;
  local_2e8 = action_19084c;
  local_2d8 = &DAT_00192fbb;
  local_2d0 = action;
  local_2c0 = &DAT_00192fc0;
  local_2b8 = action_argument_directory_open;
  local_2a8 = &DAT_00192fc5;
  local_2a0 = action_listing;
  local_290 = &DAT_00192fca;
  local_288 = &LAB_0018e6bc;
  local_278 = &DAT_00192fce;
  local_328 = 1;
  local_310 = 1;
  local_2e0 = 2;
  local_2c8 = 1;
  local_2b0 = 2;
  local_298 = 2;
  local_280 = 1;
  local_270 = &LAB_0018e26c;
  local_260 = &DAT_00192fd3;
  local_258 = action_open_connection_argument;
  local_248 = &DAT_00192fd8;
  local_240 = &LAB_0018cdfc;
  local_230 = &DAT_00192fdd;
  local_228 = command_implemented_parameter_syntax;
  local_218 = &DAT_00192fe2;
  local_210 = &LAB_0018ce44;
  local_200 = &DAT_00192fe7;
  local_1f8 = entering_passive_action;
  local_1e8 = &DAT_00192fec;
  local_1e0 = &LAB_0018ce84;
  local_1d0 = &DAT_00192ff1;
  local_1c8 = directory_action_ctor;
  local_1b8 = &DAT_00192ff5;
  local_1b0 = &LAB_0018cfd4;
  local_1a0 = &DAT_00192ffa;
  local_198 = syntax_resuming_parse;
  local_188 = &DAT_00192fff;
  local_180 = action_ftp;
  local_170 = &DAT_00193004;
  local_168 = action_directory_empty;
  local_158 = &DAT_00193008;
  local_150 = action_pending_further_information;
  local_268 = 1;
  local_250 = 2;
  local_220 = 1;
  local_208 = 1;
  local_1d8 = 1;
  local_190 = 1;
  local_178 = 1;
  local_160 = 1;
  local_148 = 1;
  local_140 = &DAT_0019300d;
  local_138 = action_name_allowed;
  local_128 = &DAT_00193012;
  local_120 = action_190674;
  local_110 = &DAT_00193017;
  local_108 = action_name_allowed_191174;
  local_f8 = &DAT_0019301c;
  local_f0 = &LAB_0018ee44;
  local_e0 = &DAT_00193021;
  local_d8 = &LAB_0018d104;
  local_c8 = &DAT_00193026;
  local_c0 = &DAT_0018d144;
  local_b0 = &DAT_0019302b;
  local_a8 = &LAB_0018d2c4;
  local_98 = s_DECRYPT_00193030;
  local_90 = crypto_self_decryption_enabled_disabled;
  local_80 = s_MTPROC_00193038;
  local_78 = mount_mnt_proc_create;
  local_68 = &DAT_0019303f;
  local_60 = &LAB_0018d854;
  local_50 = &DAT_00193044;
  local_48 = &LAB_0018ed74;
  local_38 = &DAT_00193049;
  local_30 = chmod_command_implemented_parameter;
  local_130 = 1;
  local_118 = 1;
  local_100 = 1;
  local_e8 = 1;
  local_b8 = 1;
  local_a0 = 2;
  local_28 = 1;
  DAT_00193e44 = (*(code *)0xc621eb04ce83f301)(0x360);
  if (DAT_00193e44 == 0) {
    uVar1 = 0xffffffff;
  }
  else {
    (*(code *)0x74f2fa8034eb08ce)(DAT_00193e44,local_368,0x360);
    uVar1 = 0;
  }
  return uVar1;
}

