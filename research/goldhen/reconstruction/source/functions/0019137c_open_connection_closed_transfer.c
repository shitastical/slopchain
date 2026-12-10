/*
 * GoldHEN 2.4b18.14 reconstruction -- open_connection_closed_transfer
 * address:    0x19137c
 * size:       729 bytes, 197 instructions, 28 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   150 File status okay; about to open data connection.
 | 426 Connection closed; transfer aborted.
 | 550 Requested action not taken. File unavailable.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// open_connection_closed_transfer @ 0019137c
// undefined open_connection_closed_transfer()


void open_connection_closed_transfer(undefined8 param_1,undefined8 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  long lVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined8 uVar6;
  ulong uVar7;
  long lVar8;
  uint uVar9;
  uint uVar10;
  undefined1 *puVar11;
  ulong uVar12;
  char *pcVar13;
  int iVar14;
  undefined1 auStack_20030 [131072];
  
  puVar4 = &stack0xffffffffffffffd0;
  do {
    puVar11 = puVar4;
    *(undefined4 *)(puVar11 + -0x1000) = *(undefined4 *)(puVar11 + -0x1000);
    puVar4 = puVar11 + -0x1000;
  } while (puVar11 + -0x1000 != auStack_20030);
  *(undefined8 *)(puVar11 + -0x1020) = param_1;
  *(undefined8 *)(puVar11 + -0x1030) = 0x1913b3;
  iVar5 = sub_18c83c(param_2,0,0);
  *(int *)(puVar11 + -0x1014) = iVar5;
  if (iVar5 < 0) {
    *(undefined8 *)(puVar11 + -0x1030) = 0x191581;
    uVar6 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(*(long *)(puVar11 + -0x1020) + 8),
               s_550_Requested_action_not_taken__F_001933e4,uVar6,0x20000);
    return;
  }
  *(undefined8 *)(puVar11 + -0x1030) = 0x1913dd;
  uVar6 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
  lVar8 = *(long *)(puVar11 + -0x1020);
  uVar1 = *(undefined4 *)(lVar8 + 8);
  *(undefined8 *)(puVar11 + -0x1030) = 0x1913f3;
  (*(code *)0x44d2844501e28341)(uVar1,s_150_File_status_okay__about_to_o_001936ec,uVar6,0x20000);
  *(undefined8 *)(puVar11 + -0x1030) = 0x1913fb;
  iVar5 = sub_18eca4(lVar8);
  if (iVar5 < 0) {
    *(undefined8 *)(puVar11 + -0x1030) = 0x1915c1;
    uVar6 = (*(code *)0xf98944217b8b4400)(s_425_Can_t_open_data_connection__0019367c);
    uVar1 = *(undefined4 *)(*(long *)(puVar11 + -0x1020) + 8);
    *(undefined8 *)(puVar11 + -0x1030) = 0x1915d6;
    (*(code *)0x44d2844501e28341)(uVar1,s_425_Can_t_open_data_connection__0019367c,uVar6,0x20000);
    sub_18c848(*(undefined4 *)(puVar11 + -0x1014));
    return;
  }
  lVar8 = *(long *)(puVar11 + -0x1020);
  uVar1 = *(undefined4 *)(lVar8 + 0x10);
  if (*(int *)(lVar8 + 0x34) == 1) {
    uVar1 = *(undefined4 *)(lVar8 + 0xc);
  }
  *(undefined1 **)(puVar11 + -0x1028) = puVar11 + -0x1008;
  do {
    *(undefined8 *)(puVar11 + -0x1030) = 0x191430;
    uVar7 = sub_18c824(*(undefined4 *)(puVar11 + -0x1014),*(undefined8 *)(puVar11 + -0x1028),
                         0x20000);
    *(ulong *)(puVar11 + -0x1010) = uVar7;
    uVar12 = uVar7 & 0xffffffff;
    if ((int)uVar7 < 1) {
      *(undefined8 *)(puVar11 + -0x1030) = 0x1915f9;
      sub_18c848(*(undefined4 *)(puVar11 + -0x1014));
      lVar8 = *(long *)(puVar11 + -0x1020);
      if (*(int *)(lVar8 + 0x34) != 0) {
        uVar1 = *(undefined4 *)(lVar8 + 0xc);
        *(undefined8 *)(puVar11 + -0x1030) = 0x191613;
        (*(code *)0x41c9b60f03e78302)(uVar1);
        if (*(int *)(lVar8 + 0x34) == 2) {
          uVar1 = *(undefined4 *)(*(long *)(puVar11 + -0x1020) + 0x10);
          *(undefined8 *)(puVar11 + -0x1030) = 0x191624;
          (*(code *)0x41c9b60f03e78302)(uVar1);
        }
        *(undefined4 *)(*(long *)(puVar11 + -0x1020) + 0x34) = 0;
      }
      pcVar13 = s_451_Requested_action_aborted__Lo_001934e4;
      if ((int)uVar7 == 0) {
        pcVar13 = s_226_Closing_data_connection__Req_001936a4;
      }
      *(undefined8 *)(puVar11 + -0x1030) = 0x191656;
      uVar6 = (*(code *)0xf98944217b8b4400)(pcVar13);
      goto LAB_0019153b;
    }
    pcVar13 = *(char **)(puVar11 + -0x1028);
    lVar8 = 0;
    uVar9 = 0;
    do {
      while( true ) {
        uVar10 = uVar9 + 1;
        if (*pcVar13 != '\n') break;
        iVar14 = uVar10 - (int)lVar8;
        lVar3 = *(long *)(puVar11 + -0x1028);
        *pcVar13 = '\r';
        *(uint *)(puVar11 + -0x1018) = (uint)uVar12;
        *(undefined8 *)(puVar11 + -0x1030) = 0x191493;
        iVar5 = (*(code *)0x44d2844501e28341)(uVar1,(int)lVar8 + lVar3,(long)iVar14,0x20000);
        uVar2 = *(uint *)(puVar11 + -0x1018);
        uVar12 = (ulong)uVar2;
        if (iVar14 != iVar5) goto LAB_001914e4;
        *pcVar13 = '\n';
        pcVar13 = pcVar13 + 1;
        lVar8 = (long)(int)uVar9;
        uVar9 = uVar10;
        if (uVar2 == uVar10) goto LAB_001914ad;
      }
      pcVar13 = pcVar13 + 1;
      uVar9 = uVar10;
    } while ((uint)uVar12 != uVar10);
LAB_001914ad:
    iVar5 = *(int *)(puVar11 + -0x1010);
    *(undefined8 *)(puVar11 + -0x1030) = 0x1914d1;
    iVar14 = (*(code *)0x44d2844501e28341)
                       (uVar1,*(long *)(puVar11 + -0x1028) + lVar8,(long)(iVar5 - (int)lVar8),
                        0x20000);
  } while (iVar5 - (int)lVar8 == iVar14);
LAB_001914e4:
  *(undefined8 *)(puVar11 + -0x1030) = 0x1914ed;
  sub_18c848(*(undefined4 *)(puVar11 + -0x1014));
  lVar8 = *(long *)(puVar11 + -0x1020);
  if (*(int *)(lVar8 + 0x34) != 0) {
    uVar1 = *(undefined4 *)(lVar8 + 0xc);
    *(undefined8 *)(puVar11 + -0x1030) = 0x191507;
    (*(code *)0x41c9b60f03e78302)(uVar1);
    if (*(int *)(lVar8 + 0x34) == 2) {
      uVar1 = *(undefined4 *)(*(long *)(puVar11 + -0x1020) + 0x10);
      *(undefined8 *)(puVar11 + -0x1030) = 0x191518;
      (*(code *)0x41c9b60f03e78302)(uVar1);
    }
    *(undefined4 *)(*(long *)(puVar11 + -0x1020) + 0x34) = 0;
  }
  pcVar13 = s_426_Connection_closed__transfer_a_00193764;
  *(undefined8 *)(puVar11 + -0x1030) = 0x19153b;
  uVar6 = (*(code *)0xf98944217b8b4400)(s_426_Connection_closed__transfer_a_00193764);
LAB_0019153b:
  uVar1 = *(undefined4 *)(*(long *)(puVar11 + -0x1020) + 8);
  *(undefined8 *)(puVar11 + -0x1030) = 0x191550;
  (*(code *)0x44d2844501e28341)(uVar1,pcVar13,uVar6,0x20000);
  return;
}

