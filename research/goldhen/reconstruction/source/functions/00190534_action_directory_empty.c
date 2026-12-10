/*
 * GoldHEN 2.4b18.14 reconstruction -- action_directory_empty
 * address:    0x190534
 * size:       293 bytes, 73 instructions, 15 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('550 Directory not empty.\r\n' is referenced only from this function)
 * evidence:   %s%s%s | 250 Requested file action okay, completed.
 | 550 Directory not empty.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_directory_empty @ 00190534
// undefined action_directory_empty()


void action_directory_empty(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  int *piVar3;
  char *pcVar4;
  undefined1 auStack_418 [1024];
  
  pcVar4 = *(char **)(param_1 + 0x538);
  if (pcVar4 == (char *)0x0) {
    pcVar4 = (char *)(param_1 + 0x540);
LAB_00190602:
    iVar1 = (*(code *)0x75d3854de3d349cb)(auStack_418,0x400,&DAT_00193273,pcVar4);
  }
  else {
    if (*pcVar4 == '/') goto LAB_00190602;
    pcVar4 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar4 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)
                      (auStack_418,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar4);
  }
  if ((iVar1 < 0) || (iVar1 + 1U < 0x401)) {
    iVar1 = sub_18c8b4(auStack_418);
    if (-1 < iVar1) {
      pcVar4 = s_250_Requested_file_action_okay__c_00193524;
      goto LAB_001905cf;
    }
    pcVar4 = s_550_Directory_not_empty__00193276;
    piVar3 = (int *)(*(code *)0x884402c08348094b)();
    if (*piVar3 == 0x42) goto LAB_001905cf;
  }
  pcVar4 = s_550_Requested_action_not_taken__F_001933e4;
LAB_001905cf:
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar4);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar2,0x20000);
  return;
}

