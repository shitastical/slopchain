// FUN_001154e0 @ 001154e0
// undefined FUN_001154e0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001154e0(undefined8 param_1,undefined8 param_2,undefined4 param_3)

{
  undefined8 uVar1;
  undefined1 local_12a [2];
  undefined1 local_128 [256];
  
  FUN_00114866(local_128);
  uVar1 = FUN_00117b89();
  FUN_00117c39(uVar1,local_128);
  (*ram0x0018a668)(local_12a,2,&DAT_0018504e,param_3);
  FUN_00118046(uVar1,s_GoldHEN_Auto_Apply_Cheats_0018501d,s_CheatFile_00185013,param_1);
  FUN_00118046(uVar1,s_GoldHEN_Auto_Apply_Cheats_0018501d,param_2,local_12a);
  FUN_00117f4c(uVar1,local_128);
  FUN_00117bb9(uVar1);
  return;
}

