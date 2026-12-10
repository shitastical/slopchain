// FUN_00190534 @ 00190534
// undefined FUN_00190534()


void FUN_00190534(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  int *piVar3;
  char *pcVar4;
  undefined1 auStack_418 [1024];
  
  pcVar4 = *(char **)(param_1 + 0x538);
  if (pcVar4 == (char *)0x0) {
    pcVar4 = (char *)(param_1 + 0x540);
LAB_00190602:
    iVar1 = (*(code *)0x75d3854de3d349cb)(auStack_418,0x400,&DAT_00193273,pcVar4);
  }
  else {
    if (*pcVar4 == '/') goto LAB_00190602;
    pcVar4 = s_257___s__created__001931fa + 0x13;
    if (*(char *)(param_1 + 0x541) != '\0') {
      pcVar4 = &DAT_0019305a;
    }
    iVar1 = (*(code *)0x75d3854de3d349cb)
                      (auStack_418,0x400,s__s_s_s_001931f3,param_1 + 0x540,pcVar4);
  }
  if ((iVar1 < 0) || (iVar1 + 1U < 0x401)) {
    iVar1 = FUN_0018c8b4(auStack_418);
    if (-1 < iVar1) {
      pcVar4 = s_250_Requested_file_action_okay__c_00193524;
      goto LAB_001905cf;
    }
    pcVar4 = s_550_Directory_not_empty__00193276;
    piVar3 = (int *)(*(code *)0x884402c08348094b)();
    if (*piVar3 == 0x42) goto LAB_001905cf;
  }
  pcVar4 = s_550_Requested_action_not_taken__F_001933e4;
LAB_001905cf:
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar4);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar2,0x20000);
  return;
}

