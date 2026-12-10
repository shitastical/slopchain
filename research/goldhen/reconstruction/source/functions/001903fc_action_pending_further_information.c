/*
 * GoldHEN 2.4b18.14 reconstruction -- action_pending_further_information
 * address:    0x1903fc
 * size:       295 bytes, 69 instructions, 12 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('350 Requested file action pending further information.\r\n' is referenced only from this function)
 * evidence:   %s%s%s | 350 Requested file action pending further information.
 | 550 Requested action not taken. File unavailable.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_pending_further_information @ 001903fc
// undefined action_pending_further_information()


void action_pending_further_information(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined1 auStack_498 [128];
  undefined1 local_418 [1024];
  
  pcVar3 = *(char **)(param_1 + 0x538);
  if (pcVar3 == (char *)0x0) {
    pcVar3 = (char *)(param_1 + 0x540);
  }
  else if (*pcVar3 != '/') {
    pcVar3 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar3 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)(local_418,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar3);
    goto LAB_0019046e;
  }
  iVar1 = (*(code *)0x75d3854de3d349cb)(local_418,0x400,&DAT_00193273,pcVar3);
LAB_0019046e:
  if (((iVar1 < 0) || (iVar1 + 1U < 0x401)) &&
     (iVar1 = sub_18c8c0(local_418,auStack_498), -1 < iVar1)) {
    pcVar3 = s_350_Requested_file_action_pendin_00193724;
    (*(code *)0x48178af8894800c0)(param_1 + 0x940,local_418);
  }
  else {
    pcVar3 = s_550_Requested_action_not_taken__F_001933e4;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar3);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar3,uVar2,0x20000);
  return;
}

