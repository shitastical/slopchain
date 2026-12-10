/*
 * GoldHEN 2.4b18.14 reconstruction -- action_19084c
 * address:    0x19084c
 * size:       329 bytes, 82 instructions, 13 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   %s%s%s | 550 Requested action not taken. File unavailable.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// action_19084c @ 0019084c
// undefined action_19084c()


void action_19084c(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined1 auStack_498 [128];
  undefined1 local_418 [1024];
  
  pcVar3 = *(char **)(param_1 + 0x538);
  if (pcVar3 == (char *)0x0) {
    open_connection_closing_action(param_1,param_1 + 0x540);
    return;
  }
  if (*pcVar3 == '/') {
    iVar1 = (*(code *)0x75d3854de3d349cb)(local_418,0x400,&DAT_00193273,pcVar3);
  }
  else {
    pcVar3 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar3 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)(local_418,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar3);
  }
  if ((iVar1 < 0) || (iVar1 + 1U < 0x401)) {
    iVar1 = sub_18c8c0(local_418,auStack_498);
    if (-1 < iVar1) {
      open_connection_closing_action(param_1,local_418);
      return;
    }
    iVar1 = (*(code *)0x940f4024f9830000)(&DAT_0019329b,*(undefined8 *)(param_1 + 0x538));
    if (iVar1 == 0) {
      open_connection_closing_action(param_1,param_1 + 0x540);
      return;
    }
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_550_Requested_action_not_taken__F_001933e4,uVar2,0x20000
            );
  return;
}

