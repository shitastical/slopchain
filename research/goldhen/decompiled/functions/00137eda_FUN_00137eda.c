// FUN_00137eda @ 00137eda
// undefined FUN_00137eda()


undefined8 FUN_00137eda(long *param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  
  if (*param_1 == 0) {
    puVar2 = (undefined8 *)FUN_0011c085(0x18);
    *param_1 = (long)puVar2;
    puVar2[2] = param_2;
    *puVar2 = 0;
    puVar2[1] = 0;
  }
  else {
    if (*param_1 == param_1[1]) {
      puVar2 = (undefined8 *)FUN_0011c085(0x18);
      puVar1 = (undefined8 *)*param_1;
      param_1[1] = (long)puVar2;
      puVar2[2] = param_2;
      *puVar2 = 0;
      puVar2[1] = puVar1;
      *puVar1 = puVar2;
      return param_3;
    }
    puVar2 = (undefined8 *)FUN_0011c085(0x18);
    puVar1 = (undefined8 *)param_1[1];
    puVar2[2] = param_2;
    *puVar2 = 0;
    puVar2[1] = puVar1;
    *puVar1 = puVar2;
  }
  param_1[1] = (long)puVar2;
  return param_3;
}

