// FUN_0011d29c @ 0011d29c
// undefined FUN_0011d29c()


void FUN_0011d29c(float param_1,float param_2,float param_3,float param_4,undefined8 *param_5)

{
  undefined8 uVar1;
  
  if ((((param_1 == *(float *)(param_5 + 5)) && (param_2 == *(float *)((long)param_5 + 0x2c))) &&
      (param_3 == *(float *)(param_5 + 6))) && (param_4 == *(float *)((long)param_5 + 0x34))) {
    return;
  }
  *(float *)(param_5 + 5) = param_1;
  *(float *)((long)param_5 + 0x2c) = param_2;
  *(float *)(param_5 + 6) = param_3;
  *(float *)((long)param_5 + 0x34) = param_4;
  uVar1 = FUN_001264a2();
  FUN_00138305(*param_5,s_TextColor_0018541a,uVar1);
  return;
}

