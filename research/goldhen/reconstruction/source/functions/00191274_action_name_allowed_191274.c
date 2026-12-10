/*
 * GoldHEN 2.4b18.14 reconstruction -- action_name_allowed_191274
 * address:    0x191274
 * size:       249 bytes, 65 instructions, 10 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   %s%s%s | 553 Requested file action aborted. File name not allowed.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_name_allowed_191274 @ 00191274
// undefined action_name_allowed_191274()


void action_name_allowed_191274(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined1 auStack_418 [1024];
  
  pcVar3 = *(char **)(param_1 + 0x538);
  if (pcVar3 == (char *)0x0) {
    pcVar3 = (char *)(param_1 + 0x540);
  }
  else if (*pcVar3 != '/') {
    pcVar3 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar3 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)
                      (auStack_418,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar3);
    goto LAB_001912dd;
  }
  iVar1 = (*(code *)0x75d3854de3d349cb)(auStack_418,0x400,&DAT_00193273,pcVar3);
LAB_001912dd:
  if ((-1 < iVar1) && (0x400 < iVar1 + 1U)) {
    uVar2 = (*(code *)0xf98944217b8b4400)(s_553_Requested_file_action_aborte_001934a4);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_553_Requested_file_action_aborte_001934a4,uVar2,
               0x20000);
    return;
  }
  *(undefined8 *)(param_1 + 0xd40) = 0xffffffffffffffff;
  open_connection_closing_action_190e74(param_1,auStack_418);
  return;
}

