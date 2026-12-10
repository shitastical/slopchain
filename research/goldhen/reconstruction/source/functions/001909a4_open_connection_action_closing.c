/*
 * GoldHEN 2.4b18.14 reconstruction -- open_connection_action_closing
 * address:    0x1909a4
 * size:       647 bytes, 183 instructions, 23 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   150 File status okay; about to open data connection.
 | 451 Requested action aborted. Local error in processing.
 | 226 Closing data connection. Requested file action successful.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// open_connection_action_closing @ 001909a4
// undefined open_connection_action_closing()


void open_connection_action_closing(long param_1,undefined8 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined8 uVar5;
  long lVar6;
  undefined8 uVar7;
  char *pcVar8;
  
  iVar2 = sub_18c83c(param_2,0,0);
  if (iVar2 < 0) {
    uVar5 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_550_Requested_action_not_taken__F_001933e4,uVar5,
               0x20000);
    return;
  }
  if (0 < *(long *)(param_1 + 0xd40)) {
    lVar6 = sub_18c8f0(iVar2,*(long *)(param_1 + 0xd40),0);
    if (lVar6 < 0) {
      pcVar8 = s_550_Requested_action_not_taken__F_001933e4;
      goto LAB_00190bff;
    }
  }
  uVar5 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_150_File_status_okay__about_to_o_001936ec,uVar5,0x20000)
  ;
  iVar3 = sub_18eca4(param_1);
  if (-1 < iVar3) {
    uVar1 = *(undefined4 *)(param_1 + 0x10);
    if (*(int *)(param_1 + 0x34) == 1) {
      uVar1 = *(undefined4 *)(param_1 + 0xc);
    }
    uVar5 = (*(code *)0xc621eb04ce83f301)(0x20000);
    do {
      (*(code *)0x6348f901080cb60f)(uVar5,0,0x20000);
      iVar3 = sub_18c824(iVar2,uVar5,0x20000);
      if (iVar3 < 1) {
        (*(code *)0xd341c9894417740f)(uVar5);
        sub_18c848(iVar2);
        if (*(int *)(param_1 + 0x34) != 0) {
          (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
          if (*(int *)(param_1 + 0x34) == 2) {
            (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
          }
          *(undefined4 *)(param_1 + 0x34) = 0;
        }
        pcVar8 = s_451_Requested_action_aborted__Lo_001934e4;
        if (iVar3 == 0) {
          pcVar8 = s_226_Closing_data_connection__Req_001936a4;
        }
        uVar5 = (*(code *)0xf98944217b8b4400)(pcVar8);
        (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar8,uVar5,0x20000);
        return;
      }
      iVar4 = (*(code *)0x44d2844501e28341)(uVar1,uVar5,(long)iVar3,0x20000);
    } while (iVar4 == iVar3);
    sub_18c848(iVar2);
    if (*(int *)(param_1 + 0x34) != 0) {
      (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
      if (*(int *)(param_1 + 0x34) == 2) {
        (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
      }
      *(undefined4 *)(param_1 + 0x34) = 0;
    }
    uVar7 = (*(code *)0xf98944217b8b4400)(s_426_Connection_closed__transfer_a_00193764);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_426_Connection_closed__transfer_a_00193764,uVar7,
               0x20000);
    (*(code *)0xd341c9894417740f)(uVar5);
    return;
  }
  pcVar8 = s_425_Can_t_open_data_connection__0019367c;
LAB_00190bff:
  uVar5 = (*(code *)0xf98944217b8b4400)(pcVar8);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar8,uVar5,0x20000);
  sub_18c848(iVar2);
  return;
}

