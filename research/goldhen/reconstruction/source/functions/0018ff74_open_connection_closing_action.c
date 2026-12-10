/*
 * GoldHEN 2.4b18.14 reconstruction -- open_connection_closing_action
 * address:    0x18ff74
 * size:       595 bytes, 155 instructions, 19 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   150 File status okay; about to open data connection.
 | 226 Closing data connection. Requested file action successful.
 | 425 Can't open data connection.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// open_connection_closing_action @ 0018ff74
// undefined open_connection_closing_action()


void open_connection_closing_action(long param_1,undefined8 param_2)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  long lVar4;
  char *pcVar5;
  undefined1 local_4f0 [8];
  undefined1 local_4e8 [20];
  undefined4 local_4d4;
  undefined1 local_4b8 [8];
  ushort local_4b0;
  undefined1 local_438 [1032];
  
  iVar1 = sub_18c8c0(param_2,local_4b8);
  if (iVar1 < 0) {
    return;
  }
  if ((local_4b0 & 0xf000) == 0x4000) {
    lVar3 = (*(code *)0xfde18100003000)(param_2);
    if (lVar3 == 0) {
      pcVar5 = s_550_Requested_action_not_taken__F_001933e4;
      goto LAB_001901a3;
    }
    uVar2 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_150_File_status_okay__about_to_o_001936ec,uVar2,
               0x20000);
    iVar1 = sub_18eca4(param_1);
    if (-1 < iVar1) {
      (*(code *)0x214b81d1891b75ff)(local_4f0);
      (*(code *)0xe7831079ff8440db)(local_4f0,local_4e8);
      while (lVar4 = (*(code *)0xeb40ce830353880f)(lVar3), lVar4 != 0) {
        (*(code *)0x75d3854de3d349cb)(local_438,0x400,&DAT_00193270,param_2,lVar4 + 8);
        sub_18eea4(param_1,local_438,lVar4 + 8,local_4d4);
      }
      (*(code *)0x884407e583410c24)(lVar3);
      goto LAB_0019002e;
    }
    (*(code *)0x884407e583410c24)(lVar3);
  }
  else {
    uVar2 = (*(code *)0xf98944217b8b4400)(s_150_File_status_okay__about_to_o_001936ec);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_150_File_status_okay__about_to_o_001936ec,uVar2,
               0x20000);
    iVar1 = sub_18eca4(param_1);
    if (-1 < iVar1) {
      (*(code *)0x214b81d1891b75ff)(local_4f0);
      (*(code *)0xe7831079ff8440db)(local_4f0,local_4e8);
      sub_18eea4(param_1,param_2,param_2,local_4d4);
LAB_0019002e:
      uVar2 = (*(code *)0xf98944217b8b4400)(s_226_Closing_data_connection__Req_001936a4);
      (*(code *)0x44d2844501e28341)
                (*(undefined4 *)(param_1 + 8),s_226_Closing_data_connection__Req_001936a4,uVar2,
                 0x20000);
      if (*(int *)(param_1 + 0x34) != 0) {
        (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
        if (*(int *)(param_1 + 0x34) == 2) {
          (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
        }
        *(undefined4 *)(param_1 + 0x34) = 0;
      }
      return;
    }
  }
  pcVar5 = s_425_Can_t_open_data_connection__0019367c;
LAB_001901a3:
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar5);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar5,uVar2,0x20000);
  return;
}

