/*
 * GoldHEN 2.4b18.14 reconstruction -- config_json_gold_hen_cheats_parse
 * address:    0x116ec2
 * size:       733 bytes, 189 instructions, 44 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('.json' is referenced only from this function)
 * evidence:   .json | /user/data/GoldHEN/cheats/json/ | /user/data/GoldHEN/cheats/shn/
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_json_gold_hen_cheats_parse @ 00116ec2
// undefined config_json_gold_hen_cheats_parse()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool config_json_gold_hen_cheats_parse(char param_1)

{
  undefined8 *puVar1;
  char cVar2;
  byte bVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  char *pcVar7;
  long lVar8;
  undefined4 *puVar9;
  bool bVar10;
  int local_25c;
  int local_258;
  int local_254;
  undefined1 local_250 [256];
  undefined4 local_150 [72];
  
  bVar3 = 0;
  eboot_bin(local_250);
  local_25c = 0;
  local_258 = 0;
  local_254 = 0;
  lVar4 = sub_11468c(s__user_data_GoldHEN_cheats_json__0018514c,local_250,s__json_00185146,
                       &local_25c);
  lVar5 = sub_11468c(s__user_data_GoldHEN_cheats_shn__00185171,local_250,&DAT_0018516c,&local_258)
  ;
  lVar6 = sub_11468c(s__user_data_GoldHEN_cheats_mc4__00185195,local_250,&DAT_00185190,&local_254)
  ;
  puVar9 = local_150;
  for (lVar8 = 0x46; lVar8 != 0; lVar8 = lVar8 + -1) {
    *puVar9 = 0;
    puVar9 = puVar9 + (ulong)bVar3 * -2 + 1;
  }
  if (param_1 != '\0') {
    cheat_gold_hen_auto(local_150);
  }
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] = '\0';
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] = '\0';
  pcVar7 = s__text__ZN4Mono12Get_PropertyIPvE_00189d9d + 7;
  do {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(pcVar7,0,0x80);
    pcVar7 = pcVar7 + 0xa0;
  } while (pcVar7 != s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3 + 1);
  for (bVar3 = 0; (int)(uint)bVar3 < local_25c; bVar3 = bVar3 + 1) {
    if (7 < (byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32]) goto LAB_00116fd1;
    puVar1 = (undefined8 *)(lVar4 + (ulong)bVar3 * 8);
    cVar2 = cheat_gold_hen_cheats_json_parse(*puVar1);
    if (cVar2 != '\0') {
      if (param_1 != '\0') {
        sub_1158c2(local_150,*puVar1);
      }
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] + '\x01';
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] + '\x01';
    }
  }
  for (bVar3 = 0; (int)(uint)bVar3 < local_258; bVar3 = bVar3 + 1) {
    if (7 < (byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32]) goto LAB_00116fd1;
    puVar1 = (undefined8 *)(lVar5 + (ulong)bVar3 * 8);
    cVar2 = cheat_gold_hen_cheats_shn(*puVar1);
    if (cVar2 != '\0') {
      if (param_1 != '\0') {
        sub_1158c2(local_150,*puVar1);
      }
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] + '\x01';
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] + '\x01';
    }
  }
  bVar3 = 0;
  while (((int)(uint)bVar3 < local_254 &&
         ((byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] < 8))) {
    puVar1 = (undefined8 *)(lVar6 + (ulong)bVar3 * 8);
    cVar2 = cheat_gold_hen_cheats_mc4(*puVar1);
    if (cVar2 != '\0') {
      if (param_1 != '\0') {
        sub_1158c2(local_150,*puVar1);
      }
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] + '\x01';
      s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] =
           s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] + '\x01';
    }
    bVar3 = bVar3 + 1;
  }
LAB_00116fd1:
  bVar3 = 0;
  if (lVar4 != 0) {
    for (; (int)(uint)bVar3 < local_25c; bVar3 = bVar3 + 1) {
      (*ram0x0018a690)(*(undefined8 *)(lVar4 + (ulong)bVar3 * 8));
    }
    (*ram0x0018a690)(lVar4);
  }
  bVar3 = 0;
  if (lVar5 != 0) {
    for (; (int)(uint)bVar3 < local_258; bVar3 = bVar3 + 1) {
      (*ram0x0018a690)(*(undefined8 *)(lVar5 + (ulong)bVar3 * 8));
    }
    (*ram0x0018a690)(lVar5);
  }
  bVar3 = 0;
  if (lVar6 != 0) {
    for (; (int)(uint)bVar3 < local_254; bVar3 = bVar3 + 1) {
      (*ram0x0018a690)(*(undefined8 *)(lVar6 + (ulong)bVar3 * 8));
    }
    (*ram0x0018a690)(lVar6);
  }
  bVar3 = sub_114dca();
  if (7 < bVar3) {
    bVar3 = 0;
  }
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] = bVar3;
  s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] = sub_114fe6();
  if (param_1 != '\0') {
    sub_115920(local_150);
  }
  bVar10 = s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32] != '\0';
  return bVar10;
}

