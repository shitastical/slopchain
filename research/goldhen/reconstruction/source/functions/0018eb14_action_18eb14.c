/*
 * GoldHEN 2.4b18.14 reconstruction -- action_18eb14
 * address:    0x18eb14
 * size:       376 bytes, 92 instructions, 16 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   250 Requested file action okay, completed.
 | 550 Requested action not taken. File unavailable.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_18eb14 @ 0018eb14
// undefined action_18eb14()


void action_18eb14(long param_1)

{
  undefined1 *puVar1;
  int iVar2;
  undefined8 uVar3;
  undefined1 *puVar4;
  long lVar5;
  char *pcVar6;
  undefined1 auStack_498 [128];
  undefined1 local_418 [1024];
  
  iVar2 = (*(code *)0x940f4024f9830000)
                    (*(undefined8 *)(param_1 + 0x538),s_FTP_is_shutting_down____00193ca3 + 0x15);
  if (iVar2 == 0) {
    puVar1 = (undefined1 *)(param_1 + 0x540);
    puVar4 = (undefined1 *)(*(code *)0x83d189f1440ff684)(puVar1,0x2f);
    if (puVar4 == (undefined1 *)0x0) {
      pcVar6 = s_550_Requested_action_not_taken__F_001933e4;
    }
    else {
      if (puVar1 == puVar4) {
        (*(code *)0x48178af8894800c0)(puVar1,&DAT_0019305a);
      }
      else {
        *puVar4 = 0;
      }
      pcVar6 = s_250_Requested_file_action_okay__c_00193524;
    }
    uVar3 = (*(code *)0xf98944217b8b4400)(pcVar6);
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar6,uVar3,0x20000);
    return;
  }
  iVar2 = (*(code *)0x940f4024f9830000)
                    (*(undefined8 *)(param_1 + 0x538),s_FTP_is_shutting_down____00193ca3 + 0x16);
  if (iVar2 == 0) {
    lVar5 = param_1 + 0x540;
    *(long *)(param_1 + 0x538) = lVar5;
  }
  else {
    lVar5 = *(long *)(param_1 + 0x538);
  }
  iVar2 = sub_18e614(local_418,param_1,lVar5);
  if (iVar2 == 0) {
    iVar2 = sub_18c8c0(local_418,auStack_498);
    if (-1 < iVar2) {
      pcVar6 = s_250_Requested_file_action_okay__c_00193524;
      (*(code *)0xf7c058d4c108a11)(param_1 + 0x540,local_418,0x400);
      goto LAB_0018ebb5;
    }
  }
  pcVar6 = s_550_Requested_action_not_taken__F_001933e4;
LAB_0018ebb5:
  uVar3 = (*(code *)0xf98944217b8b4400)(pcVar6);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar6,uVar3,0x20000);
  return;
}

