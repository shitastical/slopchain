/*
 * GoldHEN 2.4b18.14 reconstruction -- open_connection_closing_action_190e74
 * address:    0x190e74
 * size:       733 bytes, 186 instructions, 33 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('452 Requested action not taken. Insufficient storage space in system.\r\n' is referenced only from this function)
 * evidence:   150 File status okay; about to open data connection.
 | 226 Closing data connection. Requested file action successful.
 | 451 Requested action aborted. Local error in processing.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// open_connection_closing_action_190e74 @ 00190e74
// undefined open_connection_closing_action_190e74()


void open_connection_closing_action_190e74(long param_1,undefined8 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined8 uVar4;
  long lVar5;
  int *piVar6;
  char *pcVar7;
  int iVar8;
  undefined1 auStack_b8 [72];
  long local_70;
  
  if (*(long *)(param_1 + 0xd40) == -1) {
    iVar8 = 0x20a;
  }
  else {
    iVar8 = (-(uint)(*(long *)(param_1 + 0xd40) == 0) & 0x400) + 0x202;
  }
  iVar8 = sub_18c83c(param_2,iVar8,~*(uint *)(param_1 + 0xd4c) & 0x1ff);
  if (iVar8 < 0) {
    pcVar7 = s_550_Requested_action_not_taken__F_001933e4;
  }
  else {
    if ((0 < *(long *)(param_1 + 0xd40)) &&
       ((((iVar2 = sub_18c8cc(iVar8,auStack_b8), iVar2 < 0 ||
          (local_70 < *(long *)(param_1 + 0xd40))) || (lVar5 = sub_192e0b(0x1e0,iVar8), lVar5 < 0)
         ) || (lVar5 = sub_18c8f0(iVar8,0,2), lVar5 < 0)))) {
      sub_18c848(iVar8);
      uVar4 = (*(code *)0xf98944217b8b4400)(s_451_Requested_action_aborted__Lo_001934e4);
      (*(code *)0x44d2844501e28341)
                (*(undefined4 *)(param_1 + 8),s_451_Requested_action_aborted__Lo_001934e4,uVar4,
                 0x20000);
      return;
    }
    uVar4 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_150_File_status_okay__about_to_o_001936ec,uVar4,
               0x20000);
    iVar2 = sub_18eca4(param_1);
    if (iVar2 < 0) {
      pcVar7 = s_425_Can_t_open_data_connection__0019367c;
      sub_18c848(iVar8);
    }
    else {
      uVar1 = *(undefined4 *)(param_1 + 0x10);
      if (*(int *)(param_1 + 0x34) == 1) {
        uVar1 = *(undefined4 *)(param_1 + 0xc);
      }
      lVar5 = (*(code *)0xc621eb04ce83f301)(0x20000);
      if (lVar5 != 0) {
        do {
          iVar2 = (*(code *)0x314518ebdb3145c7)(uVar1,lVar5,0x20000,0);
          if (iVar2 < 1) {
            (*(code *)0xd341c9894417740f)(lVar5);
            sub_18c848(iVar8);
            if (*(int *)(param_1 + 0x34) != 0) {
              (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
              if (*(int *)(param_1 + 0x34) == 2) {
                (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
              }
              *(undefined4 *)(param_1 + 0x34) = 0;
            }
            if (iVar2 == 0) {
              pcVar7 = s_226_Closing_data_connection__Req_001936a4;
            }
            else {
              pcVar7 = s_452_Requested_action_not_taken__I_001937bc;
              piVar6 = (int *)(*(code *)0x884402c08348094b)();
              if (*piVar6 != 0x1c) {
                pcVar7 = s_426_Connection_closed__transfer_a_00193764;
              }
            }
            goto LAB_0019105d;
          }
          iVar3 = sub_18c830(iVar8,lVar5,(long)iVar2);
        } while (iVar2 == iVar3);
        (*(code *)0xd341c9894417740f)(lVar5);
      }
      sub_18c848(iVar8);
      if (*(int *)(param_1 + 0x34) != 0) {
        (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
        if (*(int *)(param_1 + 0x34) == 2) {
          (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
        }
        *(undefined4 *)(param_1 + 0x34) = 0;
      }
      pcVar7 = s_451_Requested_action_aborted__Lo_001934e4;
    }
  }
LAB_0019105d:
  uVar4 = (*(code *)0xf98944217b8b4400)(pcVar7);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar7,uVar4,0x20000);
  return;
}

