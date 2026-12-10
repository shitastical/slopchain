// FUN_0010333b @ 0010333b
// undefined FUN_0010333b()


undefined8
FUN_0010333b(undefined8 param_1,undefined4 param_2,undefined8 param_3,undefined8 param_4,
            undefined4 param_5)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  
  iVar1 = FUN_00105922(param_3,0x601,0x180,param_1);
  if (iVar1 == -1) {
    uVar3 = 0xffffffff;
    lVar2 = 0;
  }
  else {
    uVar3 = 0xffffffff;
    lVar2 = FUN_00113e99(param_5);
    if (lVar2 != 0) {
      uVar3 = 0;
      FUN_00105c09(param_2,param_4,0,param_1);
      FUN_0010586a(param_2,lVar2,param_5,param_1);
      FUN_001058c6(iVar1,lVar2,param_5,param_1);
    }
  }
  FUN_00113eb1(lVar2);
  if (iVar1 != -1) {
    FUN_0010597e(iVar1,param_1);
  }
  return uVar3;
}

