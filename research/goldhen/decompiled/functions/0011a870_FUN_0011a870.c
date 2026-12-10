// FUN_0011a870 @ 0011a870
// undefined FUN_0011a870()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0011a870(undefined4 *param_1)

{
  undefined8 uVar1;
  undefined1 auStack_158 [16];
  undefined1 local_148 [16];
  undefined1 local_138 [264];
  
  if (*(long *)(param_1 + 6) != 0) {
    FUN_0011a7b6(*(long *)(param_1 + 6),local_138);
    uVar1 = FUN_00117b89();
    (*ram0x0018a668)(auStack_158,0x10,&DAT_0018504e,*param_1);
    (*ram0x0018a668)(local_148,0x10,&DAT_0018504e,param_1[1]);
    FUN_00118046(uVar1,s_GoldHEN_Game_Stats_001858fd,s_Time_Played_001858f1,auStack_158);
    FUN_00118046(uVar1,s_GoldHEN_Game_Stats_001858fd,s_Game_Starts_00185910,local_148);
    FUN_00117f4c(uVar1,local_138);
    FUN_00117bb9(uVar1);
  }
  return;
}

