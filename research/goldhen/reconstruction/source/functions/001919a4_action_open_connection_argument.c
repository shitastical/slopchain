/*
 * GoldHEN 2.4b18.14 reconstruction -- action_open_connection_argument
 * address:    0x1919a4
 * size:       1103 bytes, 276 instructions, 45 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   550 Requested action not taken. File unavailable.
 | 425 Can't open data connection.
 | 501 Argument is not a directory.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_open_connection_argument @ 001919a4
// undefined action_open_connection_argument()


void action_open_connection_argument(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  undefined8 *puVar4;
  long lVar5;
  long lVar6;
  undefined8 uVar7;
  long lVar8;
  char *pcVar9;
  undefined1 *puVar10;
  undefined8 *puVar11;
  int iVar12;
  int local_4c4;
  undefined1 local_4b8 [128];
  undefined1 local_438 [1032];
  
  if (*(long *)(param_1 + 0x538) == 0) {
    puVar10 = (undefined1 *)(param_1 + 0x540);
  }
  else {
    puVar10 = local_438;
    iVar1 = sub_18e614(puVar10,param_1);
    if ((iVar1 != 0) || (iVar1 = sub_18c8c0(puVar10,local_4b8), iVar1 < 0)) {
      pcVar9 = s_550_Requested_action_not_taken__F_001933e4;
      goto LAB_001919f0;
    }
  }
  lVar3 = (*(code *)0xfde18100003000)(puVar10);
  if (lVar3 == 0) {
    pcVar9 = s_501_Argument_is_not_a_directory__00193794;
LAB_001919f0:
    uVar2 = (*(code *)0xf98944217b8b4400)(pcVar9);
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar9,uVar2,0x20000);
    return;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_150_File_status_okay__about_to_o_001936ec,uVar2,0x20000)
  ;
  iVar1 = sub_18eca4(param_1);
  if (iVar1 < 0) {
    pcVar9 = s_425_Can_t_open_data_connection__0019367c;
    goto LAB_001919f0;
  }
  puVar4 = (undefined8 *)(*(code *)0xc621eb04ce83f301)(0);
  if (puVar4 == (undefined8 *)0x0) {
    local_4c4 = 0;
LAB_00191b74:
    if (*(int *)(param_1 + 0x34) != 0) {
      (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
      if (*(int *)(param_1 + 0x34) == 2) {
        (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
      }
      *(undefined4 *)(param_1 + 0x34) = 0;
    }
    uVar2 = (*(code *)0xf98944217b8b4400)(s_451_Requested_action_aborted__Lo_001934e4);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_451_Requested_action_aborted__Lo_001934e4,uVar2,
               0x20000);
LAB_00191bd2:
    if (local_4c4 == 0) goto LAB_00191c75;
  }
  else {
    local_4c4 = 0;
    lVar8 = 8;
    while (lVar5 = (*(code *)0xeb40ce830353880f)(lVar3), lVar5 != 0) {
      lVar5 = lVar5 + 8;
      iVar1 = (*(code *)0x940f4024f9830000)(lVar5,s_FTP_is_shutting_down____00193ca3 + 0x16);
      if ((iVar1 != 0) &&
         (iVar1 = (*(code *)0x940f4024f9830000)(lVar5,s_FTP_is_shutting_down____00193ca3 + 0x15),
         iVar1 != 0)) {
        lVar6 = (*(code *)0xf98944217b8b4400)(lVar5);
        lVar6 = (*(code *)0xc621eb04ce83f301)(lVar6 + 3);
        if (lVar6 == 0) goto LAB_00191b74;
        (*(code *)0x8a44cb8941cdb60f)(lVar6,s_200_MLST_OPTS__s_0019313d + 0xe,lVar5);
        local_4c4 = local_4c4 + 1;
        puVar4 = (undefined8 *)(*(code *)0xc5388c0ff480000)(puVar4,lVar8);
        if (puVar4 == (undefined8 *)0x0) goto LAB_00191b74;
        *(long *)((long)puVar4 + lVar8 + -8) = lVar6;
        lVar8 = lVar8 + 8;
      }
    }
    sub_1918c4(puVar4);
    if (local_4c4 == 0) {
      uVar2 = (*(code *)0xf98944217b8b4400)(s_226_Closing_data_connection__Req_001936a4);
      (*(code *)0x44d2844501e28341)
                (*(undefined4 *)(param_1 + 8),s_226_Closing_data_connection__Req_001936a4,uVar2,
                 0x20000);
      if (*(int *)(param_1 + 0x34) == 0) goto LAB_00191c75;
LAB_00191d62:
      (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
      if (*(int *)(param_1 + 0x34) == 2) {
        (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
      }
      *(undefined4 *)(param_1 + 0x34) = 0;
      goto LAB_00191bd2;
    }
    puVar11 = puVar4;
    do {
      while (uVar2 = *puVar11, *(int *)(param_1 + 0x34) != 1) {
        uVar7 = (*(code *)0xf98944217b8b4400)(uVar2);
        puVar11 = puVar11 + 1;
        (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 0x10),uVar2,uVar7,0x20000);
        if (puVar11 == puVar4 + (ulong)(local_4c4 - 1) + 1) goto LAB_00191d21;
      }
      uVar7 = (*(code *)0xf98944217b8b4400)();
      puVar11 = puVar11 + 1;
      (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 0xc),uVar2,uVar7,0x20000);
    } while (puVar11 != puVar4 + (ulong)(local_4c4 - 1) + 1);
LAB_00191d21:
    uVar2 = (*(code *)0xf98944217b8b4400)(s_226_Closing_data_connection__Req_001936a4);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_226_Closing_data_connection__Req_001936a4,uVar2,
               0x20000);
    if (*(int *)(param_1 + 0x34) != 0) goto LAB_00191d62;
  }
  if (local_4c4 < 9) {
    iVar1 = 0;
  }
  else {
    iVar1 = (local_4c4 - 9U & 0xfffffff8) + 8;
    iVar12 = 0;
    puVar11 = puVar4 + 9;
    do {
      (*(code *)0xd341c9894417740f)(puVar11[-9]);
      iVar12 = iVar12 + 8;
      (*(code *)0xd341c9894417740f)(puVar11[-8]);
      (*(code *)0xd341c9894417740f)(puVar11[-7]);
      (*(code *)0xd341c9894417740f)(puVar11[-6]);
      (*(code *)0xd341c9894417740f)(puVar11[-5]);
      (*(code *)0xd341c9894417740f)(puVar11[-4]);
      (*(code *)0xd341c9894417740f)(puVar11[-3]);
      (*(code *)0xd341c9894417740f)(puVar11[-2]);
      puVar11 = puVar11 + 8;
    } while (iVar12 != iVar1);
  }
  lVar8 = (long)iVar1;
  do {
    puVar11 = puVar4 + lVar8;
    lVar8 = lVar8 + 1;
    (*(code *)0xd341c9894417740f)(*puVar11);
  } while ((int)lVar8 < local_4c4);
LAB_00191c75:
  (*(code *)0xd341c9894417740f)(puVar4);
  (*(code *)0x884407e583410c24)(lVar3);
  return;
}

