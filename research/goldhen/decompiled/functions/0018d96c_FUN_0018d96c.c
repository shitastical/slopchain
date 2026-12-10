// FUN_0018d96c @ 0018d96c
// undefined FUN_0018d96c()


void FUN_0018d96c(long param_1)

{
  int iVar1;
  int *piVar2;
  undefined8 uVar3;
  char *pcVar4;
  
  iVar1 = FUN_0018c8a8(s__mnt_proc_001930cf,0x1ff);
  if (iVar1 < 0) {
    piVar2 = (int *)(*(code *)0x884402c08348094b)();
    if (*piVar2 != 0x11) {
      pcVar4 = s_550_Failed_to_create__mnt_proc__0019341c;
      goto LAB_0018d9bc;
    }
  }
  iVar1 = FUN_0018c884(s_procfs_001930d9,s__mnt_proc_001930cf,0,0);
  if (-1 < iVar1) {
    uVar3 = (*(code *)0xf98944217b8b4400)(s_200_Command_okay__00192f27);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_200_Command_okay__00192f27,uVar3,0x20000);
    return;
  }
  pcVar4 = s_550_Failed_to_mount_procfs__001930e0;
LAB_0018d9bc:
  uVar3 = (*(code *)0xf98944217b8b4400)(pcVar4);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar3,0x20000);
  uVar3 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_550_Requested_action_not_taken__F_001933e4,uVar3,0x20000
            );
  return;
}

