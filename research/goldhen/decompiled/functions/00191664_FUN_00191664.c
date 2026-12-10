// FUN_00191664 @ 00191664
// undefined FUN_00191664()


/* WARNING: Removing unreachable block (ram,0x001917d4) */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void FUN_00191664(long param_1)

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
    iVar1 = FUN_0018c194(local_838);
    if (iVar1 != 0) {
      local_840 = 0x1917c4;
      iVar1 = FUN_0018c20c(local_838);
      if (iVar1 != 0) {
        iVar1 = (*(code *)0x75d3854de3d349cb)
                          (auStack_c38,0x400,s__user_temp_ftp_temp_file__d__d_00193804,
                           *(undefined4 *)(param_1 + 8),1);
        if ((-1 < iVar1) && (iVar1 < 0x400)) {
          while ((iVar1 = FUN_0018c904(auStack_c38), iVar1 != 0 &&
                 (lVar3 = (*(code *)0xf98944217b8b4400)(auStack_c38), lVar3 + 1U < 0x400))) {
            (*(code *)0xca894140000000c8)(auStack_c38,&DAT_0019329e);
          }
          FUN_0018c714(local_838,auStack_c38,0);
          (*(code *)0x48178af8894800c0)(local_438,auStack_c38);
          local_840 = 0x191897;
          FUN_001909a4(param_1,local_438);
          local_840 = 0x19189f;
          FUN_0018c854(local_438);
          return;
        }
        pcVar4 = s_451_Requested_action_aborted__Lo_001934e4;
        goto LAB_00191755;
      }
    }
  }
  if (*(char *)(param_1 + 0xd48) != '\0') {
    local_840 = 0x191713;
    FUN_001909a4();
    return;
  }
  local_840 = 0x191799;
  FUN_0019137c(param_1,local_838);
  return;
}

