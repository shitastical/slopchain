/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_cheats_shn
 * address:    0x11604e
 * size:       1429 bytes, 291 instructions, 20 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   /user/data/GoldHEN/cheats/shn | %s/%s | &quot;
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_cheats_shn @ 0011604e
// undefined cheat_gold_hen_cheats_shn()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 cheat_gold_hen_cheats_shn(undefined8 param_1)

{
  char *pcVar1;
  int iVar2;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  long lVar6;
  undefined8 *puVar7;
  undefined8 uVar8;
  undefined8 *puVar9;
  undefined8 uVar10;
  undefined4 *puVar11;
  undefined4 *puVar12;
  byte bVar13;
  undefined4 auStack_2a8 [2];
  undefined8 uStack_2a0;
  undefined4 auStack_298 [10];
  undefined8 uStack_270;
  long local_260;
  long local_258;
  undefined8 local_250;
  undefined8 local_248;
  undefined8 local_240;
  undefined8 local_238;
  long local_230;
  uint local_228;
  int local_224;
  undefined8 local_220;
  undefined8 local_218;
  undefined8 local_210;
  undefined8 local_208;
  int local_200;
  undefined1 local_1fa;
  undefined1 local_1f9;
  undefined8 local_1f8;
  undefined1 local_1f0 [8];
  undefined8 local_1e8;
  undefined8 local_1e0;
  undefined8 local_1d8;
  undefined1 local_1d0;
  undefined4 local_1cc;
  undefined8 *local_1c8;
  undefined4 local_1c0 [2];
  undefined8 local_1b8;
  undefined1 local_1b0;
  undefined8 local_1a8;
  undefined8 local_1a0;
  undefined8 local_198;
  undefined8 local_190;
  undefined8 local_188 [10];
  undefined1 local_138 [264];
  
  bVar13 = 0;
  local_228 = (uint)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31];
  iVar2 = local_228 * 0xa0 + 0x189da4;
  uStack_270 = 0x116095;
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._14_8_)(iVar2,param_1);
  uStack_270 = 0x1160b1;
  (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)
            (local_138,s__s__s_00185051,s__user_data_GoldHEN_cheats_shn_00184f2a,iVar2);
  uStack_270 = 0x1160c5;
  iVar2 = cheat_sub_127b39(local_138,&local_1f8,local_1f0,0);
  if (iVar2 == 0) {
    uStack_270 = 0x1160ef;
    cheat_sub_127ef8(local_1f8,&DAT_00185094,&DAT_00185092);
    uStack_270 = 0x116107;
    cheat_sub_127ef8(local_1f8,&DAT_00185099,s_<_Cheatline>_00185103 + 0xb);
    uStack_270 = 0x11611b;
    cheat_sub_127ef8(local_1f8,s__quot__0018509e,&DAT_001850a6);
    uStack_270 = 0x116133;
    cheat_sub_127ef8(local_1f8,&DAT_001850a8,&DAT_001850a5);
    uStack_270 = 0x116147;
    cheat_sub_127ef8(local_1f8,&DAT_001850a9,&DAT_001850a6);
    uStack_270 = 0x11615f;
    cheat_sub_127ef8(local_1f8,&DAT_001850ac,&DAT_001850ad);
    uStack_270 = 0x11616a;
    uVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(local_1f8);
    uStack_270 = 0x116177;
    lVar4 = cheat_sub_12a19c(local_1f8,uVar3);
    if (lVar4 != 0) {
      uStack_270 = 0x11618b;
      uVar3 = cheat_sub_129a47(lVar4);
      uStack_270 = 0x11619d;
      lVar5 = cheat_sub_12a323(uVar3,s_Moder_001850af);
      uStack_270 = 0x1161af;
      lVar6 = cheat_sub_12a323(uVar3,s_Process_001850b5);
      if (lVar6 != 0) {
        uStack_270 = 0x1161c2;
        puVar7 = (undefined8 *)sub_11c085(0x10);
        *puVar7 = 0;
        puVar7[1] = 0;
        if (lVar5 != 0) {
          uStack_270 = 0x1161e8;
          cheat_sub_137eda(puVar7,lVar5);
          local_230 = (long)(int)local_228;
          lVar5 = local_230 * 0xa0;
          *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar5 + 0x2a) = puVar7;
          uStack_270 = 0x11620d;
          puVar7 = (undefined8 *)sub_11c085(0x10);
          pcVar1 = s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar5 + 0x32;
          pcVar1[0] = '\0';
          pcVar1[1] = '\0';
          pcVar1[2] = '\0';
          pcVar1[3] = '\0';
          *puVar7 = 0;
          puVar7[1] = 0;
          uStack_270 = 0x116231;
          local_224 = cheat_sub_129a61(uVar3);
          local_258 = 0;
          do {
            if (local_224 <= (int)local_258) {
              uStack_270 = 0x1165a0;
              cheat_sub_129a18(lVar4,0);
              uStack_270 = 0x1165ab;
              (*ram0x0018a690)(local_1f8);
              lVar4 = (long)(int)local_228 * 0xa0;
              pcVar1 = s__text__ZN4Mono12Get_PropertyIPvE_00189d9d + lVar4 + 3;
              pcVar1[0] = '\x01';
              pcVar1[1] = '\0';
              pcVar1[2] = '\0';
              pcVar1[3] = '\0';
              *(undefined8 **)(s__text__ZN4Mono16Get_Static_Field_00189e06 + lVar4 + 0x22) = puVar7;
              return CONCAT71((int7)((ulong)(s__text__ZN10LinkedListI11CheatOff_00189d46 + lVar4 + 2
                                            ) >> 8),1);
            }
            uStack_270 = 0x116259;
            uVar8 = cheat_sub_129a78(uVar3,local_258);
            uStack_270 = 0x116264;
            puVar9 = (undefined8 *)cheat_sub_129a50(uVar8);
            uStack_270 = 0x11627b;
            iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                              (*puVar9,s_Next_Cheat_001851e4 + 5,puVar9[1]);
            if (iVar2 == 0) {
              uStack_270 = 0x11628e;
              local_250 = cheat_sub_12a323(uVar8,s_System_Text_00188dbc + 7);
              uStack_270 = 0x1162a2;
              local_248 = cheat_sub_12a323(uVar8,s_Description_001850bd);
              local_1fa = 0;
LAB_001162f8:
              uStack_270 = 0x116302;
              puVar9 = (undefined8 *)sub_11c085(0x10);
              *puVar9 = 0;
              puVar9[1] = 0;
              uStack_270 = 0x11631c;
              local_200 = cheat_sub_129a61(uVar8);
              for (local_260 = 0; (int)local_260 < local_200; local_260 = local_260 + 1) {
                uStack_270 = 0x116344;
                uVar10 = cheat_sub_129a78(uVar8,local_260);
                uStack_270 = 0x116356;
                lVar5 = cheat_sub_12a48c(uVar10,s_Absolute_001850d1);
                if (lVar5 != 0) {
                  uStack_270 = 0x116366;
                  (*ram0x0018a690)(lVar5);
                }
                uStack_270 = 0x11637b;
                local_1f9 = lVar5 != 0;
                local_240 = cheat_sub_12a48c(uVar10,s_Offset_001850da);
                uStack_270 = 0x11638f;
                local_238 = cheat_sub_12a48c(uVar10,s_Section_001850e1);
                uStack_270 = 0x1163a3;
                local_220 = cheat_sub_12a48c(uVar10,s_ValueOn_001850e9);
                uStack_270 = 0x1163b5;
                cheat_sub_127da2(local_220,0x2d);
                uStack_270 = 0x1163c4;
                uVar10 = cheat_sub_12a48c(uVar10,s_ValueOff_001850f1);
                uStack_270 = 0x1163d4;
                cheat_sub_127da2(uVar10,0x2d);
                uStack_270 = 0x1163e6;
                local_208 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._33_8_)
                                      (local_240,0,0x10);
                uStack_270 = 0x1163fb;
                local_210 = cheat_sub_127894(uVar10,&local_1e8);
                local_218 = local_220;
                uStack_270 = 0x11641a;
                local_220 = cheat_sub_127894(local_220,local_188);
                uStack_270 = 0x11642a;
                local_1c0[0] = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._8_8_)
                                         (local_238);
                local_1b8 = local_208;
                local_1a0 = local_1e8;
                local_1a8 = local_210;
                local_198 = local_220;
                local_1b0 = local_1f9;
                local_190 = local_188[0];
                puVar11 = local_1c0;
                puVar12 = auStack_2a8;
                for (lVar5 = 0xe; lVar5 != 0; lVar5 = lVar5 + -1) {
                  *puVar12 = *puVar11;
                  puVar11 = puVar11 + (ulong)bVar13 * -2 + 1;
                  puVar12 = puVar12 + (ulong)bVar13 * -2 + 1;
                }
                cheat_sub_137f5a(puVar9);
                uStack_270 = 0x1164b9;
                (*ram0x0018a690)(local_240);
                uStack_270 = 0x1164c4;
                (*ram0x0018a690)(local_238);
                uStack_270 = 0x1164cf;
                (*ram0x0018a690)(local_218);
                uStack_270 = 0x1164d8;
                (*ram0x0018a690)(uVar10);
              }
              *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 + local_230 * 0xa0 + 0x32) =
                   *(int *)(s__text__ZN4Mono16Get_Static_Field_00189e06 + local_230 * 0xa0 + 0x32) +
                   1;
              uStack_270 = 0x11651e;
              (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)(local_188,&DAT_00185048);
              uStack_270 = 0x116527;
              local_1e8 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(local_188);
              local_1cc = 0;
              local_1c8 = puVar9;
              local_1e0 = local_250;
              local_1d8 = local_248;
              local_1d0 = local_1fa;
              puVar9 = &local_1e8;
              puVar11 = auStack_298;
              for (lVar5 = 10; lVar5 != 0; lVar5 = lVar5 + -1) {
                *puVar11 = *(undefined4 *)puVar9;
                puVar9 = (undefined8 *)((long)puVar9 + (ulong)bVar13 * -8 + 4);
                puVar11 = puVar11 + (ulong)bVar13 * -2 + 1;
              }
              uStack_2a0 = 0x116588;
              cheat_sub_137ff8(puVar7);
            }
            else {
              uStack_270 = 0x1162c3;
              iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._30_8_)
                                (*puVar9,s_StartUP_001850c9,puVar9[1]);
              if (iVar2 == 0) {
                uStack_270 = 0x1162da;
                local_250 = cheat_sub_12a323(uVar8,s_System_Text_00188dbc + 7);
                uStack_270 = 0x1162ee;
                local_248 = cheat_sub_12a323(uVar8,s_Description_001850bd);
                local_1fa = 1;
                goto LAB_001162f8;
              }
            }
            local_258 = local_258 + 1;
          } while( true );
        }
      }
    }
  }
  return 0;
}

