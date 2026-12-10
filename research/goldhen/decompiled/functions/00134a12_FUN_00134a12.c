// FUN_00134a12 @ 00134a12
// undefined FUN_00134a12()


long FUN_00134a12(long param_1,undefined4 param_2,undefined8 *param_3,uint param_4)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined1 local_490 [32];
  undefined8 local_470;
  undefined8 local_468;
  
  if (param_3 != (undefined8 *)0x0) {
    *param_3 = 0;
  }
  iVar1 = FUN_00134588(param_1,param_2,local_490);
  lVar2 = 0;
  if (iVar1 != 0) {
    uVar3 = local_468;
    if ((param_4 & 0x400) != 0) {
      uVar3 = local_470;
    }
    lVar2 = (**(code **)(param_1 + 0x28))(*(undefined8 *)(param_1 + 0x40),1,uVar3);
    if (lVar2 == 0) {
      *(undefined4 *)(param_1 + 0x1c) = 0x10;
    }
    else {
      iVar1 = FUN_001345c0(param_1,param_2,lVar2,uVar3,param_4,0);
      if (iVar1 == 0) {
        (**(code **)(param_1 + 0x30))(*(undefined8 *)(param_1 + 0x40),lVar2,0,local_490);
        lVar2 = 0;
      }
      else if (param_3 != (undefined8 *)0x0) {
        *param_3 = uVar3;
      }
    }
  }
  return lVar2;
}

