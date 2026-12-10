// FUN_00191274 @ 00191274
// undefined FUN_00191274()


void FUN_00191274(long param_1)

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
  FUN_00190e74(param_1,auStack_418);
  return;
}

