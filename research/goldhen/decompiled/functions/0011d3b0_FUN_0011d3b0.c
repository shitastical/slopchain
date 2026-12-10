// FUN_0011d3b0 @ 0011d3b0
// undefined FUN_0011d3b0()


void FUN_0011d3b0(ulong param_1,undefined4 param_2,undefined8 *param_3)

{
  float fVar1;
  
  *(float *)(param_3 + 3) = (float)param_1;
  *(undefined4 *)((long)param_3 + 0x1c) = param_2;
  if (*(int *)((long)param_3 + 0x24) == 2) {
    fVar1 = (float)FUN_0011d374();
  }
  else {
    if (*(int *)((long)param_3 + 0x24) != 1) goto LAB_0011d406;
    fVar1 = (float)FUN_0011d374();
    fVar1 = fVar1 * DAT_001866c8;
  }
  param_1 = (ulong)(uint)((float)param_1 - fVar1);
LAB_0011d406:
  FUN_001385c9(param_1,*param_3,&DAT_0018591e);
  FUN_001385c9(param_2,*param_3,&DAT_00185576);
  return;
}

