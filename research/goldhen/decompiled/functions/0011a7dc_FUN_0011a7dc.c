// FUN_0011a7dc @ 0011a7dc
// undefined FUN_0011a7dc()


void FUN_0011a7dc(undefined8 *param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined1 auStack_118 [256];
  
  if (param_1[3] != 0) {
    FUN_0011a7b6(param_1[3],auStack_118);
    iVar1 = FUN_00127b12(auStack_118);
    if (iVar1 == 0) {
      *param_1 = 0;
    }
    else {
      uVar2 = FUN_00117b89();
      FUN_00117c39(uVar2,auStack_118);
      FUN_00118137(uVar2,s_GoldHEN_Game_Stats_001858fd,s_Time_Played_001858f1,param_1);
      FUN_00118137(uVar2,s_GoldHEN_Game_Stats_001858fd,s_Game_Starts_00185910,(long)param_1 + 4);
      FUN_00117bb9(uVar2);
    }
  }
  return;
}

