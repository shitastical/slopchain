// FUN_001901d4 @ 001901d4
// undefined FUN_001901d4()


void FUN_001901d4(long param_1)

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
    goto LAB_00190241;
  }
  iVar1 = (*(code *)0x75d3854de3d349cb)(auStack_418,0x400,&DAT_00193273,pcVar3);
LAB_00190241:
  if ((iVar1 < 0) || (iVar1 + 1U < 0x401)) {
    pcVar3 = s_550_Requested_action_not_taken__F_001933e4;
    iVar1 = FUN_0018c854(auStack_418);
    if (-1 < iVar1) {
      pcVar3 = s_250_Requested_file_action_okay__c_00193524;
    }
  }
  else {
    pcVar3 = s_550_Requested_action_not_taken__F_001933e4;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar3);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar3,uVar2,0x20000);
  return;
}

