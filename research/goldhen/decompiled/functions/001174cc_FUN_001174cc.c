// FUN_001174cc @ 001174cc
// undefined FUN_001174cc()


void FUN_001174cc(undefined8 param_1,char param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  
  uVar1 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4);
  uVar2 = FUN_00138145(uVar1,&DAT_001851bf);
  uVar1 = FUN_00138145(uVar1,&DAT_001851c2);
  uVar3 = FUN_0011e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4 + 5);
  uVar4 = 0;
  if (param_2 != '\0') {
    uVar4 = FUN_0011e5a2(s_Prev_Cheat_001851c5);
  }
  FUN_001381a0(DAT_0018a9b0,uVar3,param_1,s_SetExtendedProperty_001851d0,uVar2,uVar4);
  uVar2 = 0;
  if (param_2 != '\0') {
    uVar2 = FUN_0011e5a2(s_Next_Cheat_001851e4);
  }
  FUN_001381a0(DAT_0018a9b0,uVar3,param_1,s_SetExtendedProperty_001851d0,uVar1,uVar2);
  return;
}

