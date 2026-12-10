// FUN_0019084c @ 0019084c
// undefined FUN_0019084c()


void FUN_0019084c(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined1 auStack_498 [128];
  undefined1 local_418 [1024];
  
  pcVar3 = *(char **)(param_1 + 0x538);
  if (pcVar3 == (char *)0x0) {
    FUN_0018ff74(param_1,param_1 + 0x540);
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
    iVar1 = FUN_0018c8c0(local_418,auStack_498);
    if (-1 < iVar1) {
      FUN_0018ff74(param_1,local_418);
      return;
    }
    iVar1 = (*(code *)0x940f4024f9830000)(&DAT_0019329b,*(undefined8 *)(param_1 + 0x538));
    if (iVar1 == 0) {
      FUN_0018ff74(param_1,param_1 + 0x540);
      return;
    }
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_550_Requested_action_not_taken__F_001933e4,uVar2,0x20000
            );
  return;
}

