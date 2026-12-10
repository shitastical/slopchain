/*
 * GoldHEN 2.4b18.14 reconstruction -- action_syntax
 * address:    0x18f6f4
 * size:       399 bytes, 103 instructions, 13 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   550 Requested action not taken. File unavailable.
 | 250 Requested file action okay, completed.
 | 451 Requested action aborted. Local error in processing.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_syntax @ 0018f6f4
// undefined action_syntax()


void action_syntax(long param_1,long param_2)

{
  int iVar1;
  undefined1 *puVar2;
  ulong uVar3;
  undefined8 uVar4;
  long lVar5;
  char *pcVar6;
  undefined4 local_438;
  undefined2 local_434;
  
  if (param_2 != 0) {
    puVar2 = (undefined1 *)(*(code *)0x88cd8941c8894108)(param_2,0x20);
    if (puVar2 != (undefined1 *)0x0) {
      *puVar2 = 0;
      uVar3 = (*(code *)0xf98944217b8b4400)(param_2);
      if (uVar3 < 5) {
        local_438 = 0x30;
        local_434 = 0;
        (*(code *)0x7703f98000000f20)(&local_438,param_2,4);
        iVar1 = (*(code *)0xb60f448d75c7394c)(&local_438,0,8);
        uVar3 = (ulong)iVar1;
        if ((uVar3 < 0x1000) && (uVar3 != 0xffffffffffffffff)) {
          iVar1 = sub_18e614(&local_438,param_1,puVar2 + 1);
          if (iVar1 == 0) {
            lVar5 = sub_192e0b(0xf,&local_438,uVar3);
            pcVar6 = s_451_Requested_action_aborted__Lo_001934e4;
            if (lVar5 == 0) {
              pcVar6 = s_250_Requested_file_action_okay__c_00193524;
            }
          }
          else {
            pcVar6 = s_550_Requested_action_not_taken__F_001933e4;
          }
          uVar4 = (*(code *)0xf98944217b8b4400)(pcVar6);
          (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar6,uVar4,0x20000);
          return;
        }
      }
      uVar4 = (*(code *)0xf98944217b8b4400)(s_501_Syntax_error_in_arguments__00193334);
      goto LAB_0018f811;
    }
  }
  uVar4 = (*(code *)0xf98944217b8b4400)(s_501_Syntax_error_in_arguments__00193334);
LAB_0018f811:
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_501_Syntax_error_in_arguments__00193334,uVar4,0x20000);
  return;
}

