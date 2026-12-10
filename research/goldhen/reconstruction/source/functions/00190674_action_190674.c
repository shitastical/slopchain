/*
 * GoldHEN 2.4b18.14 reconstruction -- action_190674
 * address:    0x190674
 * size:       449 bytes, 109 instructions, 17 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('213 %ld\r\n' is referenced only from this function)
 * evidence:   %s%s%s | 213 %ld
 | 550 Requested action not taken. File unavailable.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_190674 @ 00190674
// undefined action_190674()


void action_190674(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined1 auStack_9a8 [72];
  long local_960;
  undefined1 local_928 [1024];
  undefined1 local_528 [1288];
  
  pcVar3 = *(char **)(param_1 + 0x538);
  if (pcVar3 == (char *)0x0) {
    pcVar3 = (char *)(param_1 + 0x540);
  }
  else if (*pcVar3 != '/') {
    pcVar3 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar3 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)(local_928,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar3);
    goto LAB_001906e9;
  }
  iVar1 = (*(code *)0x75d3854de3d349cb)(local_928,0x400,&DAT_00193273,pcVar3);
LAB_001906e9:
  if (((iVar1 < 0) || (iVar1 + 1U < 0x401)) &&
     (iVar1 = sub_18c8c0(local_928,auStack_9a8), -1 < iVar1)) {
    if (((DAT_00193d58 == 0) || (iVar1 = self(local_928), iVar1 == 0)) ||
       ((iVar1 = sub_18c20c(local_928), iVar1 == 0 ||
        (local_960 = sub_18c714(local_928,0,1), 0 < local_960)))) {
      (*(code *)0x75d3854de3d349cb)(local_528,0x4ff,s_213__ld_00193291,local_960);
      uVar2 = (*(code *)0xf98944217b8b4400)(local_528);
      (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),local_528,uVar2,0x20000);
      return;
    }
    pcVar3 = s_451_Requested_action_aborted__Lo_001934e4;
  }
  else {
    pcVar3 = s_550_Requested_action_not_taken__F_001933e4;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar3);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar3,uVar2,0x20000);
  return;
}

