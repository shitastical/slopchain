// FUN_00113e55 @ 00113e55
// undefined FUN_00113e55()


void FUN_00113e55(long param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  long lVar2;
  long lVar3;
  
  lVar3 = *(long *)(param_1 + 8);
  if ((lVar3 != 0) && (param_2 != (undefined4 *)0x0)) {
    lVar2 = *(long *)(lVar3 + 0x40);
    lVar3 = *(long *)(lVar3 + 0x48);
    if ((lVar2 != 0) && (lVar3 != 0)) {
      uVar1 = param_2[3];
      *(undefined4 *)(lVar2 + 4) = *param_2;
      *(undefined4 *)(lVar2 + 8) = param_2[1];
      *(undefined4 *)(lVar2 + 0x14) = param_2[2];
      **(undefined4 **)(lVar2 + 0x118) = uVar1;
      *(undefined8 *)(lVar2 + 0x58) = *(undefined8 *)(param_2 + 4);
      *(undefined8 *)(lVar2 + 0x60) = *(undefined8 *)(param_2 + 6);
      *(undefined8 *)(lVar2 + 0x68) = *(undefined8 *)(param_2 + 8);
      *(undefined8 *)(lVar2 + 0x30) = *(undefined8 *)(param_2 + 10);
      *(undefined8 *)(lVar3 + 0x10) = *(undefined8 *)(param_2 + 0xc);
      *(undefined8 *)(lVar3 + 0x20) = *(undefined8 *)(param_2 + 0xe);
      *(undefined8 *)(lVar3 + 0x18) = *(undefined8 *)(param_2 + 0x10);
    }
  }
  return;
}

