// FUN_00118dec @ 00118dec
// undefined FUN_00118dec()


undefined8
FUN_00118dec(int *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4,
            undefined8 param_5,undefined4 param_6,undefined8 param_7)

{
  long lVar1;
  undefined8 uVar2;
  undefined8 in_R10;
  
  lVar1 = FUN_0011e806(param_2,param_3,param_4,param_5,param_6);
  if (lVar1 == 0) {
    return 0;
  }
  if (*param_1 == 1) {
    uVar2 = FUN_00118c68();
    return uVar2;
  }
  uVar2 = FUN_00118dd0(param_1,lVar1,param_7,in_R10);
  return uVar2;
}

