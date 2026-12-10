// FUN_00131a4a @ 00131a4a
// undefined FUN_00131a4a()


undefined4 FUN_00131a4a(long param_1,ulong param_2,ulong param_3,uint param_4)

{
  long lVar1;
  int iVar2;
  long lVar3;
  undefined4 uVar4;
  
  *(undefined1 **)(param_1 + 0x50) = &LAB_0012baf6;
  *(undefined8 *)(param_1 + 0x58) = 0;
  if ((param_4 >> 0xf & 1) != 0) {
    *(undefined1 **)(param_1 + 0x48) = &LAB_0012ba2a;
  }
  *(long *)(param_1 + 0x60) = param_1;
  iVar2 = FUN_00131933(param_1,param_2,param_4);
  uVar4 = 0;
  if (iVar2 != 0) {
    *(undefined4 *)(param_1 + 0x18) = 3;
    if (param_2 < param_3) {
      param_2 = param_3;
    }
    uVar4 = 1;
    if (param_2 != 0) {
      lVar1 = *(long *)(param_1 + 0x68);
      lVar3 = (**(code **)(param_1 + 0x28))(*(undefined8 *)(param_1 + 0x40),1,param_2);
      *(long *)(lVar1 + 0x80) = lVar3;
      if (lVar3 == 0) {
        FUN_0012bbc5(param_1,0);
        uVar4 = 0;
        *(undefined4 *)(param_1 + 0x1c) = 0x10;
      }
      else {
        *(ulong *)(*(long *)(param_1 + 0x68) + 0x90) = param_2;
      }
    }
  }
  return uVar4;
}

