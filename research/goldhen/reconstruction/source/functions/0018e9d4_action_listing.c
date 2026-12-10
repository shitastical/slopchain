/*
 * GoldHEN 2.4b18.14 reconstruction -- action_listing
 * address:    0x18e9d4
 * size:       302 bytes, 80 instructions, 11 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('250-Listing %s\r\n' is referenced only from this function)
 * evidence:   550 Requested action not taken. File unavailable.
 | 250-Listing %s
 | 451 Requested action aborted. Local error in processing.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_listing @ 0018e9d4
// undefined action_listing()


void action_listing(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  char *pcVar4;
  undefined1 auStack_938 [1024];
  undefined1 local_538 [1288];
  
  iVar1 = sub_18e614(auStack_938,param_1,*(undefined8 *)(param_1 + 0x538));
  if (iVar1 == 0) {
    iVar1 = sub_18c8c0(auStack_938,local_538);
    if (-1 < iVar1) {
      lVar3 = *(long *)(param_1 + 0x538);
      if (lVar3 == 0) {
        lVar3 = param_1 + 0x540;
      }
      (*(code *)0x75d3854de3d349cb)(local_538,0x4ff,s_250_Listing__s_0019322b,lVar3);
      uVar2 = (*(code *)0xf98944217b8b4400)(local_538);
      (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),local_538,uVar2,0x20000);
      lVar3 = *(long *)(param_1 + 0x538);
      if (lVar3 == 0) {
        lVar3 = param_1 + 0x540;
      }
      pcVar4 = s_451_Requested_action_aborted__Lo_001934e4;
      iVar1 = unique_modify_unix_owner_18de24(param_1,auStack_938,lVar3,0);
      if (iVar1 == 0) {
        pcVar4 = s_250_Requested_file_action_okay__c_00193524;
      }
      uVar2 = (*(code *)0xf98944217b8b4400)(pcVar4);
      goto LAB_0018ea22;
    }
  }
  pcVar4 = s_550_Requested_action_not_taken__F_001933e4;
  uVar2 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
LAB_0018ea22:
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar2,0x20000);
  return;
}

