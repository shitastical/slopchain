/*
 * GoldHEN 2.4b18.14 reconstruction -- action_argument_directory_open
 * address:    0x190c34
 * size:       541 bytes, 140 instructions, 21 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   550 Requested action not taken. File unavailable.
 | 501 Argument is not a directory.
 | 150 File status okay; about to open data connection.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_argument_directory_open @ 00190c34
// undefined action_argument_directory_open()


void action_argument_directory_open(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  char *pcVar5;
  undefined1 *puVar6;
  undefined1 auStack_848 [1024];
  undefined1 local_448 [1048];
  
  puVar6 = auStack_848;
  if (*(long *)(param_1 + 0x538) == 0) {
    puVar6 = (undefined1 *)(param_1 + 0x540);
  }
  else {
    iVar1 = sub_18e614(auStack_848,param_1);
    if ((iVar1 != 0) || (iVar1 = sub_18c8c0(auStack_848,local_448), iVar1 < 0)) {
      pcVar5 = s_550_Requested_action_not_taken__F_001933e4;
      goto LAB_00190c7f;
    }
  }
  lVar3 = (*(code *)0xfde18100003000)(puVar6);
  if (lVar3 != 0) {
    uVar2 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_150_File_status_okay__about_to_o_001936ec,uVar2,
               0x20000);
    iVar1 = sub_18eca4(param_1);
    if (iVar1 < 0) {
      uVar2 = (*(code *)0xf98944217b8b4400)(s_425_Can_t_open_data_connection__0019367c);
      (*(code *)0x44d2844501e28341)
                (*(undefined4 *)(param_1 + 8),s_425_Can_t_open_data_connection__0019367c,uVar2,
                 0x20000);
      (*(code *)0x884407e583410c24)(lVar3);
      return;
    }
    do {
      lVar4 = (*(code *)0xeb40ce830353880f)(lVar3);
      if (lVar4 == 0) {
        pcVar5 = s_226_Closing_data_connection__Req_001936a4;
        goto LAB_00190dbd;
      }
      iVar1 = (*(code *)0x75d3854de3d349cb)(local_448,0x401,&DAT_00193270,puVar6,lVar4 + 8);
    } while ((iVar1 < 0x401) && (iVar1 = unique_modify_unix_owner_18de24(param_1,local_448,lVar4 + 8,1), iVar1 == 0));
    pcVar5 = s_451_Requested_action_aborted__Lo_001934e4;
LAB_00190dbd:
    uVar2 = (*(code *)0xf98944217b8b4400)(pcVar5);
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar5,uVar2,0x20000);
    (*(code *)0x884407e583410c24)(lVar3);
    if (*(int *)(param_1 + 0x34) == 0) {
      return;
    }
    (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
    if (*(int *)(param_1 + 0x34) == 2) {
      (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
    }
    *(undefined4 *)(param_1 + 0x34) = 0;
    return;
  }
  pcVar5 = s_501_Argument_is_not_a_directory__00193794;
LAB_00190c7f:
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar5);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar5,uVar2,0x20000);
  return;
}

