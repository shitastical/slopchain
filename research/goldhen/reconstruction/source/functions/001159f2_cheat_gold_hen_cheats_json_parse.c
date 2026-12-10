/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_cheats_json_parse
 * address:    0x1159f2
 * size:       1628 bytes, 331 instructions, 37 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('credits' is referenced only from this function)
 * evidence:   /user/data/GoldHEN/cheats/json | %s/%s | credits
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_cheats_json_parse @ 001159f2
// undefined cheat_gold_hen_cheats_json_parse()


undefined8 cheat_gold_hen_cheats_json_parse(undefined8 param_1)

{
  char *pcVar1;
  undefined1 *puVar2;
  int iVar3;
  long lVar4;
  long lVar5;
  undefined8 *puVar6;
  undefined8 uVar7;
  undefined8 *puVar8;
  long lVar9;
  long lVar10;
  undefined8 *puVar11;
  undefined8 *puVar12;
  undefined1 *puVar13;
  undefined4 *puVar14;
  undefined4 *puVar15;
  bool bVar16;
  byte bVar17;
  undefined1 local_a030 [40960];
  
  bVar17 = 0;
  puVar2 = &stack0xffffffffffffffd0;
  do {
    puVar13 = puVar2;
    *(undefined4 *)(puVar13 + -0x1000) = *(undefined4 *)(puVar13 + -0x1000);
    puVar2 = puVar13 + -0x1000;
  } while (puVar13 + -0x1000 != local_a030);
  *(uint *)(puVar13 + -0x1234) = (uint)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31];
  iVar3 = (uint)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x189da4;
  *(undefined8 *)(puVar13 + -0x1240) = 0x115a51;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(iVar3,param_1);
  *(undefined8 *)(puVar13 + -0x1240) = 0x115a6d;
  (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)
            (puVar13 + -0x1108,s__s__s_00185051,s__user_data_GoldHEN_cheats_json_00184f0b,iVar3);
  *(undefined8 *)(puVar13 + -0x1240) = 0x115a81;
  iVar3 = cheat_sub_127b39(puVar13 + -0x1108,puVar13 + -0x1200,puVar13 + -0x11f8,0);
  if (iVar3 == 0) {
    *(undefined8 *)(puVar13 + -0x1240) = 0x115aa0;
    lVar4 = sub_1296b5(*(undefined8 *)(puVar13 + -0x1200),puVar13 + -0x1008,0x400);
    if (lVar4 != 0) {
      *(undefined8 *)(puVar13 + -0x1240) = 0x115abb;
      lVar5 = sub_1292ba(lVar4,s_credits_00185057);
      if ((lVar5 != 0) && (*(int *)(lVar5 + 0x20) == 1)) {
        *(undefined8 *)(puVar13 + -0x1240) = 0x115adb;
        puVar6 = (undefined8 *)sub_11c085(0x10);
        puVar8 = *(undefined8 **)(lVar5 + 0x10);
        *puVar6 = 0;
        puVar6[1] = 0;
        for (; puVar8 != (undefined8 *)0x0; puVar8 = (undefined8 *)*puVar8) {
          uVar7 = puVar8[2];
          *(undefined8 *)(puVar13 + -0x1240) = 0x115b00;
          uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(uVar7);
          *(undefined8 *)(puVar13 + -0x1240) = 0x115b0b;
          cheat_sub_137eda(puVar6,uVar7);
        }
        lVar5 = (long)*(int *)(puVar13 + -0x1234) * 0xa0;
        *(long *)(puVar13 + -0x1230) = (long)*(int *)(puVar13 + -0x1234);
        *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar5 + 0x2a) = puVar6;
        *(undefined8 *)(puVar13 + -0x1240) = 0x115b3c;
        puVar8 = (undefined8 *)sub_11c085(0x10);
        pcVar1 = s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar5 + 0x32;
        pcVar1[0] = '\0';
        pcVar1[1] = '\0';
        pcVar1[2] = '\0';
        pcVar1[3] = '\0';
        *puVar8 = 0;
        puVar8[1] = 0;
        *(undefined8 *)(puVar13 + -0x1240) = 0x115b68;
        lVar5 = sub_1292ba(lVar4,s_master_0018505f);
        if (lVar5 != 0) {
          *(undefined8 *)(puVar13 + -0x1240) = 0x115b83;
          sub_1292f3(lVar5,s_challenged_00185066);
          *(undefined8 *)(puVar13 + -0x1240) = 0x115b92;
          lVar9 = sub_1292ba(lVar5,s_out_of_memory_00189198 + 7);
          if (lVar9 == 0) {
            return 0;
          }
          if (*(int *)(lVar9 + 0x20) != 1) {
            return 0;
          }
          *(undefined8 *)(puVar13 + -0x1240) = 0x115bb7;
          lVar10 = sub_1292f3(lVar5,s_description_00185071);
          *(undefined8 *)(puVar13 + -0x1240) = 0x115bc9;
          lVar5 = sub_1292ba(lVar5,&DAT_0018507d);
          bVar16 = false;
          if (lVar5 != 0) {
            bVar16 = *(int *)(lVar5 + 0x20) == 6;
          }
          *(undefined8 *)(puVar13 + -0x1240) = 0x115bdf;
          puVar11 = (undefined8 *)sub_11c085(0x10);
          puVar6 = *(undefined8 **)(lVar9 + 0x10);
          *puVar11 = 0;
          puVar11[1] = 0;
          for (; puVar2 = puVar13 + -0x1158, puVar6 != (undefined8 *)0x0;
              puVar6 = (undefined8 *)*puVar6) {
            *(undefined1 **)(puVar13 + -0x1218) = puVar2;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115c1d;
            uVar7 = sub_1292f3(puVar6,s_offset_00185082);
            *(undefined8 *)(puVar13 + -0x1228) = uVar7;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115c31;
            uVar7 = sub_1292f3(puVar6,s_InitIcon_001888e8 + 6);
            *(undefined8 *)(puVar13 + -0x1220) = uVar7;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115c48;
            uVar7 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._33_8_)
                              (*(undefined8 *)(puVar13 + -0x1228),0,0x10);
            *(undefined8 *)(puVar13 + -0x1228) = uVar7;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115c5c;
            uVar7 = cheat_sub_127894(*(undefined8 *)(puVar13 + -0x1220),
                                 *(undefined8 *)(puVar13 + -0x1218));
            *(undefined4 *)(puVar13 + -0x11c8) = 0;
            *(undefined8 *)(puVar13 + -0x11a0) = uVar7;
            puVar13[-0x11b8] = bVar16;
            *(undefined8 *)(puVar13 + -0x11b0) = 0;
            *(undefined8 *)(puVar13 + -0x11c0) = *(undefined8 *)(puVar13 + -0x1228);
            *(undefined8 *)(puVar13 + -0x11a8) = 0;
            *(undefined8 *)(puVar13 + -0x1198) = *(undefined8 *)(puVar13 + -0x1158);
            puVar14 = (undefined4 *)(puVar13 + -0x11c8);
            puVar15 = (undefined4 *)(puVar13 + -0x1278);
            for (lVar5 = 0xe; lVar5 != 0; lVar5 = lVar5 + -1) {
              *puVar15 = *puVar14;
              puVar14 = puVar14 + (ulong)bVar17 * -2 + 1;
              puVar15 = puVar15 + (ulong)bVar17 * -2 + 1;
            }
            *(undefined8 *)(puVar13 + -0x1280) = 0x115cc6;
            cheat_sub_137f5a(puVar11);
          }
          lVar5 = *(long *)(puVar13 + -0x1230);
          *(undefined1 **)(puVar13 + -0x1230) = puVar2;
          *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar5 * 0xa0 + 0x32) =
               *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar5 * 0xa0 + 0x32) + 1;
          *(undefined8 *)(puVar13 + -0x1240) = 0x115d0b;
          (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)(puVar2,&DAT_00185048);
          *(undefined8 *)(puVar13 + -0x1240) = 0x115d16;
          uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)
                            (*(undefined8 *)(puVar13 + -0x1230));
          *(undefined4 *)(puVar13 + -0x11e8) = 0x65646f;
          *(undefined8 *)(puVar13 + -0x1190) = uVar7;
          *(undefined8 *)(puVar13 + -0x11f0) = 0x432072657473614d;
          *(undefined8 *)(puVar13 + -0x1240) = 0x115d40;
          uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(puVar13 + -0x11f0);
          *(undefined8 *)(puVar13 + -0x1188) = uVar7;
          uVar7 = 0;
          if (lVar10 != 0) {
            *(undefined8 *)(puVar13 + -0x1240) = 0x115d56;
            uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(lVar10);
          }
          *(undefined8 *)(puVar13 + -0x1180) = uVar7;
          puVar13[-0x1178] = 1;
          *(undefined4 *)(puVar13 + -0x1174) = 0;
          *(undefined8 **)(puVar13 + -0x1170) = puVar11;
          puVar14 = (undefined4 *)(puVar13 + -0x1190);
          puVar15 = (undefined4 *)(puVar13 + -0x1268);
          for (lVar5 = 10; lVar5 != 0; lVar5 = lVar5 + -1) {
            *puVar15 = *puVar14;
            puVar14 = puVar14 + (ulong)bVar17 * -2 + 1;
            puVar15 = puVar15 + (ulong)bVar17 * -2 + 1;
          }
          *(undefined8 *)(puVar13 + -0x1270) = 0x115d9a;
          cheat_sub_137ff8(puVar8);
        }
        *(undefined8 *)(puVar13 + -0x1240) = 0x115dad;
        lVar4 = sub_1292ba(lVar4,&DAT_00185089);
        if ((lVar4 != 0) && (*(int *)(lVar4 + 0x20) == 1)) {
          puVar6 = *(undefined8 **)(lVar4 + 0x10);
          *(long *)(puVar13 + -0x1228) = (long)*(int *)(puVar13 + -0x1234);
          while( true ) {
            if (puVar6 == (undefined8 *)0x0) {
              lVar4 = (long)*(int *)(puVar13 + -0x1234) * 0xa0;
              pcVar1 = s__text__ZN4Mono12Get_PropertyIPvE_00189d9d + lVar4 + 3;
              pcVar1[0] = '\x03';
              pcVar1[1] = '\0';
              pcVar1[2] = '\0';
              pcVar1[3] = '\0';
              *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar4 + 0x22) = puVar8;
              return CONCAT71((int7)((ulong)(s__text__ZN10LinkedListI11CheatOff_00189d46 + lVar4 + 2
                                            ) >> 8),1);
            }
            *(undefined8 *)(puVar13 + -0x1240) = 0x115e98;
            uVar7 = sub_1292f3(puVar6,s_mono_class_get_field_from_name_001860f4 + 0x1a);
            *(undefined8 *)(puVar13 + -0x1230) = uVar7;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115eac;
            lVar4 = sub_1292ba(puVar6,s_out_of_memory_00189198 + 7);
            if ((lVar4 == 0) || (*(int *)(lVar4 + 0x20) != 1)) break;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115ed0;
            lVar5 = sub_1292f3(puVar6,s_description_00185071);
            bVar16 = false;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115ee5;
            lVar9 = sub_1292ba(puVar6,&DAT_0018507d);
            if (lVar9 != 0) {
              bVar16 = *(int *)(lVar9 + 0x20) == 6;
            }
            *(undefined8 *)(puVar13 + -0x1240) = 0x115efc;
            puVar12 = (undefined8 *)sub_11c085(0x10);
            puVar11 = *(undefined8 **)(lVar4 + 0x10);
            *puVar12 = 0;
            puVar12[1] = 0;
            for (; puVar11 != (undefined8 *)0x0; puVar11 = (undefined8 *)*puVar11) {
              *(undefined8 *)(puVar13 + -0x1240) = 0x115f2d;
              uVar7 = sub_1292f3(puVar11,s_offset_00185082);
              *(undefined8 *)(puVar13 + -0x1218) = uVar7;
              *(undefined8 *)(puVar13 + -0x1240) = 0x115f41;
              uVar7 = sub_1292f3(puVar11,s_InitIcon_001888e8 + 6);
              *(undefined8 *)(puVar13 + -0x1210) = uVar7;
              *(undefined8 *)(puVar13 + -0x1240) = 0x115f55;
              uVar7 = sub_1292f3(puVar11,&DAT_0018508e);
              *(undefined8 *)(puVar13 + -0x1220) = uVar7;
              *(undefined8 *)(puVar13 + -0x1240) = 0x115f6c;
              uVar7 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._33_8_)
                                (*(undefined8 *)(puVar13 + -0x1218),0,0x10);
              *(undefined8 *)(puVar13 + -0x1218) = uVar7;
              *(undefined8 *)(puVar13 + -0x1240) = 0x115f80;
              uVar7 = cheat_sub_127894(*(undefined8 *)(puVar13 + -0x1220),puVar13 + -0x11f0);
              *(undefined8 *)(puVar13 + -0x1220) = uVar7;
              *(undefined8 *)(puVar13 + -0x1240) = 0x115f97;
              uVar7 = cheat_sub_127894(*(undefined8 *)(puVar13 + -0x1210),puVar13 + -0x1158);
              *(undefined4 *)(puVar13 + -0x1190) = 0;
              *(undefined8 *)(puVar13 + -0x1168) = uVar7;
              puVar13[-0x1180] = bVar16;
              *(undefined8 *)(puVar13 + -0x1178) = *(undefined8 *)(puVar13 + -0x1220);
              *(undefined8 *)(puVar13 + -0x1188) = *(undefined8 *)(puVar13 + -0x1218);
              *(undefined8 *)(puVar13 + -0x1160) = *(undefined8 *)(puVar13 + -0x1158);
              *(undefined8 *)(puVar13 + -0x1170) = *(undefined8 *)(puVar13 + -0x11f0);
              puVar14 = (undefined4 *)(puVar13 + -0x1190);
              puVar15 = (undefined4 *)(puVar13 + -0x1278);
              for (lVar4 = 0xe; lVar4 != 0; lVar4 = lVar4 + -1) {
                *puVar15 = *puVar14;
                puVar14 = puVar14 + (ulong)bVar17 * -2 + 1;
                puVar15 = puVar15 + (ulong)bVar17 * -2 + 1;
              }
              *(undefined8 *)(puVar13 + -0x1280) = 0x11600a;
              cheat_sub_137f5a(puVar12);
            }
            *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 +
                    *(long *)(puVar13 + -0x1228) * 0xa0 + 0x32) =
                 *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 +
                         *(long *)(puVar13 + -0x1228) * 0xa0 + 0x32) + 1;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115e0f;
            (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)
                      (puVar13 + -0x1158,&DAT_00185048);
            *(undefined8 *)(puVar13 + -0x1240) = 0x115e18;
            uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(puVar13 + -0x1158)
            ;
            *(undefined8 *)(puVar13 + -0x11f0) = uVar7;
            *(undefined8 *)(puVar13 + -0x1240) = 0x115e28;
            uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)
                              (*(undefined8 *)(puVar13 + -0x1230));
            *(undefined8 *)(puVar13 + -0x11e8) = uVar7;
            uVar7 = 0;
            if (lVar5 != 0) {
              *(undefined8 *)(puVar13 + -0x1240) = 0x115e3b;
              uVar7 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(lVar5);
            }
            *(undefined8 *)(puVar13 + -0x11e0) = uVar7;
            puVar13[-0x11d8] = 0;
            *(undefined4 *)(puVar13 + -0x11d4) = 0;
            *(undefined8 **)(puVar13 + -0x11d0) = puVar12;
            puVar14 = (undefined4 *)(puVar13 + -0x11f0);
            puVar15 = (undefined4 *)(puVar13 + -0x1268);
            for (lVar4 = 10; lVar4 != 0; lVar4 = lVar4 + -1) {
              *puVar15 = *puVar14;
              puVar14 = puVar14 + (ulong)bVar17 * -2 + 1;
              puVar15 = puVar15 + (ulong)bVar17 * -2 + 1;
            }
            *(undefined8 *)(puVar13 + -0x1270) = 0x115e79;
            cheat_sub_137ff8(puVar8);
            puVar6 = (undefined8 *)*puVar6;
          }
        }
      }
    }
  }
  return 0;
}

