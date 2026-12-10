/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_cheats_mc4
 * address:    0x1165e4
 * size:       2270 bytes, 487 instructions, 49 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('</Cheat>' is referenced only from this function)
 * evidence:   /user/data/GoldHEN/cheats/mc4 | %s/%s | &quot;
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_cheats_mc4 @ 001165e4
// undefined cheat_gold_hen_cheats_mc4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 cheat_gold_hen_cheats_mc4(undefined8 param_1)

{
  char *pcVar1;
  char cVar2;
  bool bVar3;
  byte bVar4;
  int iVar5;
  undefined8 uVar6;
  long lVar7;
  long lVar8;
  ulong uVar9;
  undefined8 *puVar10;
  undefined8 uVar11;
  undefined8 *puVar12;
  undefined8 uVar13;
  long lVar14;
  uint uVar15;
  uint uVar16;
  undefined4 *puVar17;
  undefined4 *puVar18;
  byte *pbVar19;
  ulong uVar20;
  byte bVar21;
  undefined4 auStack_3e8 [2];
  undefined8 uStack_3e0;
  undefined4 auStack_3d8 [10];
  undefined8 uStack_3b0;
  long local_3a8;
  code *local_3a0;
  long local_398;
  undefined8 local_390;
  undefined8 local_388;
  undefined8 local_380;
  undefined8 local_378;
  long local_370;
  uint local_368;
  int local_364;
  undefined8 local_360;
  undefined8 local_358;
  undefined8 local_350;
  undefined8 local_348;
  int local_340;
  undefined1 local_33a;
  undefined1 local_339;
  undefined8 local_330;
  ulong local_328;
  ulong local_320;
  byte local_318 [16];
  undefined4 local_308 [8];
  undefined8 local_2e8;
  undefined8 local_2e0;
  undefined8 local_2d8;
  undefined1 local_2d0;
  undefined4 local_2cc;
  undefined8 *local_2c8;
  undefined4 local_2c0 [2];
  undefined8 local_2b8;
  undefined1 local_2b0;
  undefined8 local_2a8;
  undefined8 local_2a0;
  undefined8 local_298;
  undefined8 local_290;
  undefined8 local_288 [10];
  undefined1 local_238 [256];
  undefined1 local_138 [264];
  
  bVar21 = 0;
  local_368 = (uint)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31];
  iVar5 = local_368 * 0xa0 + 0x189da4;
  uStack_3b0 = 0x11662b;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(iVar5,param_1);
  uStack_3b0 = 0x116647;
  (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)
            (local_238,s__s__s_00185051,s__user_data_GoldHEN_cheats_mc4_00184f48,iVar5);
  uStack_3b0 = 0x116661;
  iVar5 = cheat_sub_127b39(local_238,&local_330,&local_328,0x40);
  if (iVar5 != 0) {
    return 0;
  }
  local_320 = local_328;
  uStack_3b0 = 0x116682;
  uVar6 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)();
  uStack_3b0 = 0x1166a2;
  bbb_bbbabbb(local_330,local_328,uVar6,&local_320);
  uStack_3b0 = 0x1166ad;
  (*ram0x0018a690)(local_330);
  uVar20 = local_320;
  if ((local_320 & 0xf) != 0) {
    uVar20 = (local_320 + 0x10) - (ulong)((uint)local_320 & 0xf);
  }
  uStack_3b0 = 0x1166d6;
  lVar7 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(uVar20 + 1);
  uStack_3b0 = 0x1166e7;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(lVar7,0,uVar20 + 1);
  uStack_3b0 = 0x1166fb;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(lVar7,uVar6,local_320);
  uStack_3b0 = 0x11670c;
  (*ram0x0018a690)(uVar6);
  puVar17 = &DAT_00185125;
  puVar18 = local_308;
  for (lVar14 = 8; lVar14 != 0; lVar14 = lVar14 + -1) {
    *puVar18 = *puVar17;
    puVar17 = puVar17 + (ulong)bVar21 * -2 + 1;
    puVar18 = puVar18 + (ulong)bVar21 * -2 + 1;
  }
  local_318[0] = 0xaa;
  local_318[1] = 0x15;
  local_318[2] = 0xb8;
  local_318[3] = 0x6c;
  local_318[4] = 0xf4;
  local_318[5] = 0x5c;
  local_318[6] = 0x93;
  local_318[7] = 0x54;
  local_318[8] = 0x6f;
  local_318[9] = 0x58;
  local_318[10] = 0x12;
  local_318[0xb] = 0x3f;
  local_318[0xc] = 0x88;
  local_318[0xd] = 0x5c;
  local_318[0xe] = 9;
  local_318[0xf] = 0x24;
  pbVar19 = (byte *)local_308;
  uVar16 = 4;
  do {
    uVar15 = uVar16 + 1;
    uStack_3b0 = 0x116764;
    bVar4 = sub_1280d4((byte)uVar15 & 7 ^ *pbVar19,uVar16 & 7);
    *pbVar19 = bVar4;
    pbVar19 = pbVar19 + 1;
    uVar16 = uVar15;
  } while (uVar15 != 0x24);
  uVar16 = 5;
  pbVar19 = local_318;
  do {
    cVar2 = (char)uVar16;
    uVar15 = uVar16 & 7;
    uVar16 = uVar16 + 1;
    uStack_3b0 = 0x11679a;
    bVar4 = sub_1280f2(cVar2 - 1U & 7 ^ *pbVar19,uVar15);
    *pbVar19 = bVar4;
    pbVar19 = pbVar19 + 1;
  } while (uVar16 != 0x15);
  uStack_3b0 = 0x1167ba;
  sub_128f2f(local_138,local_308,local_318);
  uStack_3b0 = 0x1167cf;
  sub_128ff3(local_138,lVar7,uVar20);
  uStack_3b0 = 0x1167e5;
  cheat_sub_127ef8(lVar7,&DAT_00185094,&DAT_00185092);
  uStack_3b0 = 0x1167fb;
  cheat_sub_127ef8(lVar7,&DAT_00185099,s_<_Cheatline>_00185103 + 0xb);
  uStack_3b0 = 0x11680d;
  cheat_sub_127ef8(lVar7,s__quot__0018509e,&DAT_001850a6);
  uStack_3b0 = 0x116823;
  cheat_sub_127ef8(lVar7,&DAT_001850a8,&DAT_001850a5);
  uStack_3b0 = 0x116835;
  cheat_sub_127ef8(lVar7,&DAT_001850a9,&DAT_001850a6);
  uStack_3b0 = 0x11684b;
  cheat_sub_127ef8(lVar7,&DAT_001850ac,&DAT_001850ad);
  uStack_3b0 = 0x116854;
  local_320 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar7);
  uVar20 = local_320;
  do {
    if (*(char *)(lVar7 + uVar20) != -3) {
      *(undefined1 *)(lVar7 + uVar20) = 0;
      local_320 = uVar20;
      break;
    }
    uVar20 = uVar20 - 1;
  } while (local_320 - 10 != uVar20);
  bVar4 = *(byte *)(lVar7 + -1 + local_320);
  if ((bVar4 != 0) && (bVar4 < local_320)) {
    lVar14 = lVar7 + local_320;
    iVar5 = 0;
    bVar3 = true;
    while (iVar5 = iVar5 + 1, iVar5 < (int)(uint)bVar4) {
      if (bVar4 != *(byte *)(lVar14 + -2)) {
        bVar3 = false;
      }
      lVar14 = lVar14 + -1;
    }
    if (bVar3) {
      local_320 = local_320 - bVar4;
      *(undefined1 *)(lVar7 + local_320) = 0;
    }
  }
  if (local_320 == 0) {
LAB_0011690c:
    if (local_320 == 0) goto LAB_00116a36;
    uStack_3b0 = 0x116936;
    uVar20 = sub_127ddc(lVar7,s_<_Cheat>_001850fa);
    uStack_3b0 = 0x11694c;
    uVar9 = sub_127ddc(lVar7,s_<_Cheatline>_00185103,local_320);
    if ((uVar20 == 0) || (uVar9 == 0)) goto LAB_00116a36;
    if (uVar20 < uVar9) {
      local_3a0 = (code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_;
      uStack_3b0 = 0x116982;
      local_3a8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                            (s_<_Cheat>_<_Trainer>_00185110);
      uStack_3b0 = 0x11698f;
      lVar14 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                         (s_<_Cheatline>_00185103);
      uStack_3b0 = 0x1169a1;
      (*local_3a0)(uVar9 + lVar14,s_<_Cheat>_<_Trainer>_00185110,local_3a8);
      uStack_3b0 = 0x1169aa;
      lVar14 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                         (s_<_Cheatline>_00185103);
      uStack_3b0 = 0x1169b6;
      lVar8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                        (s_<_Cheat>_<_Trainer>_00185110);
      *(undefined1 *)(lVar14 + uVar9 + lVar8) = 0;
      uStack_3b0 = 0x1169c7;
      local_320 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar7);
    }
    uVar6 = s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_;
    if (uVar20 <= uVar9) goto LAB_00116a36;
    uStack_3b0 = 0x1169ee;
    local_3a8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                          (s_<_Cheat>_<_Trainer>_00185110 + 9);
    uStack_3b0 = 0x1169fb;
    lVar14 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(s_<_Cheat>_001850fa);
    uStack_3b0 = 0x116a09;
    (*(code *)uVar6)(uVar20 + lVar14,s_<_Cheat>_<_Trainer>_00185110 + 9,local_3a8);
    uStack_3b0 = 0x116a12;
    lVar14 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(s_<_Cheat>_001850fa);
    uStack_3b0 = 0x116a1e;
    lVar8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                      (s_<_Cheat>_<_Trainer>_00185110 + 9);
    lVar14 = lVar14 + uVar20;
  }
  else {
    uStack_3b0 = 0x1168f6;
    lVar14 = sub_127ddc(lVar7,s_<_Cheat>_<_Trainer>_00185110 + 10);
    if (lVar14 == 0) goto LAB_0011690c;
    uStack_3b0 = 0x116907;
    lVar8 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                      (s_<_Cheat>_<_Trainer>_00185110 + 10);
  }
  *(undefined1 *)(lVar14 + lVar8) = 0;
  uStack_3b0 = 0x116a2e;
  local_320 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar7);
LAB_00116a36:
  uStack_3b0 = 0x116a3f;
  iVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(lVar7);
  uStack_3b0 = 0x116a4a;
  local_3a8 = cheat_sub_12a19c(lVar7,(long)iVar5);
  if (local_3a8 != 0) {
    uStack_3b0 = 0x116a5f;
    uVar6 = cheat_sub_129a47(local_3a8);
    uStack_3b0 = 0x116a71;
    lVar14 = cheat_sub_12a323(uVar6,s_Moder_001850af);
    uStack_3b0 = 0x116a83;
    lVar8 = cheat_sub_12a323(uVar6,s_Process_001850b5);
    if (lVar8 != 0) {
      uStack_3b0 = 0x116a96;
      puVar10 = (undefined8 *)sub_11c085(0x10);
      *puVar10 = 0;
      puVar10[1] = 0;
      if (lVar14 != 0) {
        uStack_3b0 = 0x116abc;
        cheat_sub_137eda(puVar10,lVar14);
        local_370 = (long)(int)local_368;
        lVar14 = local_370 * 0xa0;
        *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar14 + 0x2a) = puVar10;
        uStack_3b0 = 0x116aea;
        puVar10 = (undefined8 *)sub_11c085(0x10);
        pcVar1 = s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar14 + 0x32;
        pcVar1[0] = '\0';
        pcVar1[1] = '\0';
        pcVar1[2] = '\0';
        pcVar1[3] = '\0';
        *puVar10 = 0;
        puVar10[1] = 0;
        uStack_3b0 = 0x116b10;
        local_364 = cheat_sub_129a61(uVar6);
        local_3a0 = (code *)0x0;
        do {
          if (local_364 <= (int)local_3a0) {
            uStack_3b0 = 0x116e81;
            cheat_sub_129a18(local_3a8,0);
            uStack_3b0 = 0x116e8a;
            (*ram0x0018a690)(lVar7);
            lVar7 = (long)(int)local_368 * 0xa0;
            pcVar1 = s__text__ZN4Mono12Get_PropertyIPvE_00189d9d + lVar7 + 3;
            pcVar1[0] = '\x02';
            pcVar1[1] = '\0';
            pcVar1[2] = '\0';
            pcVar1[3] = '\0';
            *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar7 + 0x22) = puVar10;
            return CONCAT71((int7)((ulong)(s__text__ZN10LinkedListI11CheatOff_00189d46 + lVar7 + 2)
                                  >> 8),1);
          }
          uStack_3b0 = 0x116b38;
          uVar11 = cheat_sub_129a78(uVar6,local_3a0);
          uStack_3b0 = 0x116b43;
          puVar12 = (undefined8 *)cheat_sub_129a50(uVar11);
          uStack_3b0 = 0x116b5a;
          iVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                            (*puVar12,s_Next_Cheat_001851e4 + 5,puVar12[1]);
          if (iVar5 == 0) {
            uStack_3b0 = 0x116b6d;
            local_390 = cheat_sub_12a323(uVar11,s_System_Text_00188dbc + 7);
            uStack_3b0 = 0x116b81;
            local_388 = cheat_sub_12a323(uVar11,s_Description_001850bd);
            local_33a = 0;
LAB_00116bd8:
            uStack_3b0 = 0x116be2;
            puVar12 = (undefined8 *)sub_11c085(0x10);
            *puVar12 = 0;
            puVar12[1] = 0;
            uStack_3b0 = 0x116bfc;
            local_340 = cheat_sub_129a61(uVar11);
            for (local_398 = 0; (int)local_398 < local_340; local_398 = local_398 + 1) {
              uStack_3b0 = 0x116c24;
              uVar13 = cheat_sub_129a78(uVar11,local_398);
              uStack_3b0 = 0x116c36;
              lVar14 = cheat_sub_12a48c(uVar13,s_Absolute_001850d1);
              if (lVar14 != 0) {
                uStack_3b0 = 0x116c46;
                (*ram0x0018a690)(lVar14);
              }
              uStack_3b0 = 0x116c5b;
              local_339 = lVar14 != 0;
              local_380 = cheat_sub_12a48c(uVar13,s_Offset_001850da);
              uStack_3b0 = 0x116c6f;
              local_378 = cheat_sub_12a48c(uVar13,s_Section_001850e1);
              uStack_3b0 = 0x116c83;
              local_360 = cheat_sub_12a48c(uVar13,s_ValueOn_001850e9);
              uStack_3b0 = 0x116c95;
              cheat_sub_127da2(local_360,0x2d);
              uStack_3b0 = 0x116ca4;
              uVar13 = cheat_sub_12a48c(uVar13,s_ValueOff_001850f1);
              uStack_3b0 = 0x116cb4;
              cheat_sub_127da2(uVar13,0x2d);
              uStack_3b0 = 0x116cc6;
              local_348 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._33_8_)
                                    (local_380,0,0x10);
              uStack_3b0 = 0x116cdb;
              local_350 = cheat_sub_127894(uVar13,&local_2e8);
              local_358 = local_360;
              uStack_3b0 = 0x116cfa;
              local_360 = cheat_sub_127894(local_360,local_288);
              uStack_3b0 = 0x116d0a;
              local_2c0[0] = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._8_8_)(local_378)
              ;
              local_2b8 = local_348;
              local_2a0 = local_2e8;
              local_2a8 = local_350;
              local_298 = local_360;
              local_2b0 = local_339;
              local_290 = local_288[0];
              puVar17 = local_2c0;
              puVar18 = auStack_3e8;
              for (lVar14 = 0xe; lVar14 != 0; lVar14 = lVar14 + -1) {
                *puVar18 = *puVar17;
                puVar17 = puVar17 + (ulong)bVar21 * -2 + 1;
                puVar18 = puVar18 + (ulong)bVar21 * -2 + 1;
              }
              cheat_sub_137f5a(puVar12);
              uStack_3b0 = 0x116d99;
              (*ram0x0018a690)(local_380);
              uStack_3b0 = 0x116da4;
              (*ram0x0018a690)(local_378);
              uStack_3b0 = 0x116daf;
              (*ram0x0018a690)(local_358);
              uStack_3b0 = 0x116db8;
              (*ram0x0018a690)(uVar13);
            }
            *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 + local_370 * 0xa0 + 0x32) =
                 *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 + local_370 * 0xa0 + 0x32) + 1
            ;
            uStack_3b0 = 0x116dfe;
            (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)(local_288,&DAT_00185048);
            uStack_3b0 = 0x116e07;
            local_2e8 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(local_288);
            local_2cc = 0;
            local_2c8 = puVar12;
            local_2e0 = local_390;
            local_2d8 = local_388;
            local_2d0 = local_33a;
            puVar12 = &local_2e8;
            puVar17 = auStack_3d8;
            for (lVar14 = 10; lVar14 != 0; lVar14 = lVar14 + -1) {
              *puVar17 = *(undefined4 *)puVar12;
              puVar12 = (undefined8 *)((long)puVar12 + (ulong)bVar21 * -8 + 4);
              puVar17 = puVar17 + (ulong)bVar21 * -2 + 1;
            }
            uStack_3e0 = 0x116e68;
            cheat_sub_137ff8(puVar10);
          }
          else {
            uStack_3b0 = 0x116ba3;
            iVar5 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                              (*puVar12,s_StartUP_001850c9,puVar12[1]);
            if (iVar5 == 0) {
              uStack_3b0 = 0x116bba;
              local_390 = cheat_sub_12a323(uVar11,s_System_Text_00188dbc + 7);
              uStack_3b0 = 0x116bce;
              local_388 = cheat_sub_12a323(uVar11,s_Description_001850bd);
              local_33a = 1;
              goto LAB_00116bd8;
            }
          }
          local_3a0 = (code *)((long)local_3a0 + 1);
        } while( true );
      }
    }
  }
  return 0;
}

