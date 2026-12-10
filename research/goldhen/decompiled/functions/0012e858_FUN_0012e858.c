// FUN_0012e858 @ 0012e858
// undefined FUN_0012e858()


undefined8
FUN_0012e858(long param_1,undefined4 param_2,int param_3,int param_4,int param_5,undefined4 param_6)

{
  uint uVar1;
  undefined8 uVar2;
  long lVar3;
  
  uVar1 = FUN_0012e7eb(param_2,param_4,param_6);
  uVar2 = 0xfffffffe;
  if ((((param_1 != 0) && (uVar2 = 0xffffd8f0, param_3 == 8)) && (param_5 - 1U < 9)) &&
     ((param_4 == 0xf || (param_4 == -0xf)))) {
    *(undefined4 *)(param_1 + 0x58) = 0;
    *(undefined8 *)(param_1 + 0x60) = 1;
    *(undefined8 *)(param_1 + 0x30) = 0;
    *(undefined8 *)(param_1 + 0x68) = 0;
    *(undefined8 *)(param_1 + 0x10) = 0;
    *(undefined8 *)(param_1 + 0x28) = 0;
    if (*(long *)(param_1 + 0x40) == 0) {
      *(code **)(param_1 + 0x40) = FUN_0012a4ae;
    }
    if (*(long *)(param_1 + 0x48) == 0) {
      *(undefined1 **)(param_1 + 0x48) = &LAB_0012a4bf;
    }
    lVar3 = (**(code **)(param_1 + 0x40))(*(undefined8 *)(param_1 + 0x50),1,0x4df78);
    uVar2 = 0xfffffffc;
    if (lVar3 != 0) {
      *(long *)(param_1 + 0x38) = lVar3;
      uVar2 = FUN_0012e478(lVar3,0,0,uVar1 | 0x2000);
      if ((int)uVar2 != 0) {
        FUN_0012d740(param_1);
        uVar2 = 0xffffd8f0;
      }
    }
  }
  return uVar2;
}

