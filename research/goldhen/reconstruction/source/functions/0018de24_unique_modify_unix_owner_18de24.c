/*
 * GoldHEN 2.4b18.14 reconstruction -- unique_modify_unix_owner_18de24
 * address:    0x18de24
 * size:       1077 bytes, 238 instructions, 28 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('type=file;' is referenced only from this function)
 * evidence:   type=file; | unique=%lx-%lx; | modify=%d%02d%02d%02d%02d%02d;
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// unique_modify_unix_owner_18de24 @ 0018de24
// undefined unique_modify_unix_owner_18de24()


/* WARNING: Type propagation algorithm not settling */

undefined8 unique_modify_unix_owner_18de24(long param_1,undefined8 param_2,char *param_3,char param_4)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  char *pcVar4;
  undefined1 local_678 [16];
  undefined1 local_668 [32];
  undefined1 local_648 [32];
  undefined1 local_628 [32];
  undefined1 local_608 [32];
  undefined1 local_5e8 [48];
  undefined4 local_5b8;
  undefined4 local_5b4;
  ushort local_5b0;
  undefined4 local_5ac;
  undefined4 local_5a8;
  undefined1 local_590 [32];
  undefined8 local_570;
  undefined4 local_538;
  undefined4 local_534;
  undefined4 local_530;
  undefined4 local_52c;
  int local_528;
  int local_524;
  
  iVar1 = sub_18c8c0(param_2,&local_5b8);
  if (iVar1 < 0) {
    return 0xffffffff;
  }
  pcVar4 = s_257___s__created__001931fa + 0x13;
  if (((*(int *)(param_1 + 0xd58) != 0) &&
      (pcVar4 = s_type_file__00193150, (local_5b0 & 0xf000) == 0x4000)) &&
     (pcVar4 = s_type_dir__00193166, *param_3 == '.')) {
    pcVar4 = s_type_cdir__00193170;
    if (((param_3[1] != '\0') && (pcVar4 = s_type_dir__00193166, param_3[1] == '.')) &&
       (param_3[2] == '\0')) {
      pcVar4 = s_type_pdir__0019315b;
    }
  }
  if (*(int *)(param_1 + 0xd54) == 0) {
    iVar1 = *(int *)(param_1 + 0xd5c);
    local_608[0] = 0;
  }
  else {
    (*(code *)0x75d3854de3d349cb)(local_608,0x1a,s_size__ld__0019317b,local_570);
    iVar1 = *(int *)(param_1 + 0xd5c);
  }
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_1 + 0xd50);
    local_5e8[0] = 0;
  }
  else {
    (*(code *)0x75d3854de3d349cb)(local_5e8,0x2a,s_unique__lx__lx__00193185,local_5b8,local_5b4);
    iVar1 = *(int *)(param_1 + 0xd50);
  }
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_1 + 0xd68);
    local_628[0] = 0;
  }
  else {
    lVar2 = (*(code *)0xe7831079ff8440db)(local_590,&local_538);
    if (lVar2 == 0) {
      return 0xffffffff;
    }
    (*(code *)0x75d3854de3d349cb)
              (local_628,0x17,s_modify__d_02d_02d_02d_02d_02d__00193444,local_524 + 0x76c,
               local_528 + 1,local_52c,local_530,local_534,local_538);
    iVar1 = *(int *)(param_1 + 0xd68);
  }
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_1 + 0xd60);
    local_668[0] = 0;
  }
  else {
    (*(code *)0x75d3854de3d349cb)(local_668,0x14,s_unix_owner__d__00193195,local_5ac);
    iVar1 = *(int *)(param_1 + 0xd60);
  }
  if (iVar1 == 0) {
    iVar1 = *(int *)(param_1 + 0xd64);
    local_648[0] = 0;
  }
  else {
    (*(code *)0x75d3854de3d349cb)(local_648,0x14,s_unix_group__d__001931a4,local_5a8);
    iVar1 = *(int *)(param_1 + 0xd64);
  }
  if (iVar1 == 0) {
    local_678[0] = 0;
  }
  else {
    (*(code *)0x75d3854de3d349cb)(local_678,0x10,s_unix_mode__04o__001931b3,local_5b0 & 0xfff);
  }
  if (param_4 == '\0') {
    (*(code *)0x75d3854de3d349cb)
              (&local_538,0x4ff,s__s_s_s_s_s_s_s__s_001931c3,pcVar4,local_608,local_5e8,local_628,
               local_668,local_648,local_678,param_3);
    uVar3 = (*(code *)0xf98944217b8b4400)(&local_538);
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),&local_538,uVar3,0x20000);
  }
  else {
    (*(code *)0x75d3854de3d349cb)
              (&local_538,0x4ff,s__s_s_s_s_s_s_s__s_001931c3 + 1,pcVar4,local_608,local_5e8,
               local_628,local_668,local_648,local_678,param_3);
    if (*(int *)(param_1 + 0x34) == 1) {
      uVar3 = (*(code *)0xf98944217b8b4400)(&local_538);
      (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 0xc),&local_538,uVar3,0x20000);
    }
    else {
      uVar3 = (*(code *)0xf98944217b8b4400)();
      (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 0x10),&local_538,uVar3,0x20000);
    }
  }
  return 0;
}

