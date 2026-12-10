/*
 * GoldHEN 2.4b18.14 reconstruction -- sce_party_daemon_conf_load
 * address:    0x1205d4
 * size:       210 bytes, 55 instructions, 12 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('SecureWebProcess.self' is referenced only from this function)
 * evidence:   ScePartyDaemon | SceSpZeroConf | SecureWebProcess.self
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sce_party_daemon_conf_load @ 001205d4
// undefined sce_party_daemon_conf_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sce_party_daemon_conf_load(undefined8 param_1,char param_2)

{
  int iVar1;
  char *pcVar2;
  char *pcVar3;
  char acStack_318 [256];
  char local_218 [520];
  
  pcVar3 = acStack_318;
  iVar1 = sub_1205ba(s_ScePartyDaemon_001877bc,param_1);
  if ((iVar1 == -1) && (iVar1 = sub_1205ba(s_SceSpZeroConf_001877cb,param_1), iVar1 == -1)) {
    iVar1 = sub_1205ba(s_SecureWebProcess_self_001877d9,param_1);
  }
  if (iVar1 == 0) {
    pcVar3 = local_218;
    pcVar2 = s_Payload_launched_successfully_001877ef;
    if (param_2 == '\0') {
      return;
    }
  }
  else {
    pcVar2 = local_218;
    if (iVar1 == 2) {
      (*ram0x0018a668)(pcVar2,0x100,s_Failed_to_launch_payload__Invali_0018780d);
      pcVar3 = pcVar2;
      goto LAB_00120691;
    }
    (*ram0x0018a668)(pcVar2,0x200,s_Failed_to_launch_payload__Error__00187838,iVar1);
  }
  (*ram0x0018a668)(pcVar3,0x100,pcVar2);
LAB_00120691:
  sub_11b1fb(4,pcVar3);
  return;
}

