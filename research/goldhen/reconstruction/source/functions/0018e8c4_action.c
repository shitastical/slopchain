/*
 * GoldHEN 2.4b18.14 reconstruction -- action
 * address:    0x18e8c4
 * size:       263 bytes, 67 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('213 %d%02d%02d%02d%02d%02d\r\n' is referenced only from this function)
 * evidence:   550 Requested action not taken. File unavailable.
 | 451 Requested action aborted. Local error in processing.
 | 213 %d%02d%02d%02d%02d%02d

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action @ 0018e8c4
// undefined action()


void action(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  char *pcVar4;
  undefined4 local_9c8;
  undefined4 local_9c4;
  undefined4 local_9c0;
  undefined4 local_9bc;
  int local_9b8;
  int local_9b4;
  undefined1 local_998 [40];
  undefined1 local_970 [88];
  undefined1 local_918 [1024];
  char local_518 [1280];
  
  iVar1 = sub_18e614(local_918,param_1,*(undefined8 *)(param_1 + 0x538));
  if (iVar1 == 0) {
    iVar1 = sub_18c8c0(local_918,local_998);
    if (-1 < iVar1) {
      lVar3 = (*(code *)0xe7831079ff8440db)(local_970,&local_9c8);
      if (lVar3 == 0) {
        pcVar4 = s_451_Requested_action_aborted__Lo_001934e4;
      }
      else {
        pcVar4 = local_518;
        (*(code *)0x75d3854de3d349cb)
                  (pcVar4,0x4ff,s_213__d_02d_02d_02d_02d_02d_0019320e,local_9b4 + 0x76c,
                   local_9b8 + 1,local_9bc,local_9c0,local_9c4,local_9c8);
      }
      goto LAB_0018e905;
    }
  }
  pcVar4 = s_550_Requested_action_not_taken__F_001933e4;
LAB_0018e905:
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar4);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar2,0x20000);
  return;
}

