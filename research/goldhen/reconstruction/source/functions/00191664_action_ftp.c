/*
 * GoldHEN 2.4b18.14 reconstruction -- action_ftp
 * address:    0x191664
 * size:       591 bytes, 154 instructions, 27 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('/user/temp/ftp_temp_file_%d_%d' is referenced only from this function)
 * evidence:   %s%s%s | 550 Requested action not taken. File unavailable.
 | 451 Requested action aborted. Local error in processing.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_ftp @ 00191664
// undefined action_ftp()


/* WARNING: Removing unreachable block (ram,0x001917d4) */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void action_ftp(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  char *pcVar4;
  undefined1 auStack_c38 [1016];
  undefined8 local_840;
  undefined1 local_838 [1024];
  undefined1 local_438 [1032];
  
  pcVar4 = *(char **)(param_1 + 0x538);
  if (pcVar4 == (char *)0x0) {
    pcVar4 = (char *)(param_1 + 0x540);
LAB_0019172e:
    local_840 = 0x191742;
    iVar1 = (*(code *)0x75d3854de3d349cb)(local_838,0x400,&DAT_00193273,pcVar4);
  }
  else {
    if (*pcVar4 == '/') goto LAB_0019172e;
    pcVar4 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar4 = &DAT_0019305a;
    }
    local_840 = 0x1916de;
    iVar1 = (*(code *)0x75d3854de3d349cb)(local_838,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar4);
  }
  if ((-1 < iVar1) && (0x400 < iVar1 + 1U)) {
    pcVar4 = s_550_Requested_action_not_taken__F_001933e4;
LAB_00191755:
    local_840 = 0x191761;
    uVar2 = (*(code *)0xf98944217b8b4400)(pcVar4);
    local_840 = 0x191773;
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar2,0x20000);
    return;
  }
  if (DAT_00193d58 != 0) {
    local_840 = 0x1917b4;
    iVar1 = self(local_838);
    if (iVar1 != 0) {
      local_840 = 0x1917c4;
      iVar1 = sub_18c20c(local_838);
      if (iVar1 != 0) {
        iVar1 = (*(code *)0x75d3854de3d349cb)
                          (auStack_c38,0x400,s__user_temp_ftp_temp_file__d__d_00193804,
                           *(undefined4 *)(param_1 + 8),1);
        if ((-1 < iVar1) && (iVar1 < 0x400)) {
          while ((iVar1 = sub_18c904(auStack_c38), iVar1 != 0 &&
                 (lVar3 = (*(code *)0xf98944217b8b4400)(auStack_c38), lVar3 + 1U < 0x400))) {
            (*(code *)0xca894140000000c8)(auStack_c38,&DAT_0019329e);
          }
          sub_18c714(local_838,auStack_c38,0);
          (*(code *)0x48178af8894800c0)(local_438,auStack_c38);
          local_840 = 0x191897;
          open_connection_action_closing(param_1,local_438);
          local_840 = 0x19189f;
          sub_18c854(local_438);
          return;
        }
        pcVar4 = s_451_Requested_action_aborted__Lo_001934e4;
        goto LAB_00191755;
      }
    }
  }
  if (*(char *)(param_1 + 0xd48) != '\0') {
    local_840 = 0x191713;
    open_connection_action_closing();
    return;
  }
  local_840 = 0x191799;
  open_connection_closed_transfer(param_1,local_838);
  return;
}

