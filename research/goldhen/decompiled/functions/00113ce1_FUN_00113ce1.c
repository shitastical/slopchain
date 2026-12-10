// FUN_00113ce1 @ 00113ce1
// undefined FUN_00113ce1()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00113ce1(long param_1,undefined4 *param_2)

{
  long lVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  
  if (param_1 != 0) {
    lVar1 = *(long *)(param_1 + 0x40);
    lVar2 = *(long *)(param_1 + 0x48);
    if ((lVar1 != 0) && (lVar2 != 0)) {
      puVar3 = *(undefined4 **)(lVar1 + 0x118);
      if (param_2 != (undefined4 *)0x0) {
        *param_2 = *(undefined4 *)(lVar1 + 4);
        param_2[1] = *(undefined4 *)(lVar1 + 8);
        param_2[2] = *(undefined4 *)(lVar1 + 0x14);
        param_2[3] = *puVar3;
        *(undefined8 *)(param_2 + 4) = *(undefined8 *)(lVar1 + 0x58);
        *(undefined8 *)(param_2 + 10) = *(undefined8 *)(lVar1 + 0x30);
        *(undefined8 *)(param_2 + 6) = *(undefined8 *)(lVar1 + 0x60);
        *(undefined8 *)(param_2 + 8) = *(undefined8 *)(lVar1 + 0x68);
        *(undefined8 *)(param_2 + 0xc) = *(undefined8 *)(lVar2 + 0x10);
        *(undefined8 *)(param_2 + 0xe) = *(undefined8 *)(lVar2 + 0x20);
        *(undefined8 *)(param_2 + 0x10) = *(undefined8 *)(lVar2 + 0x18);
      }
      puVar5 = _DAT_0019c798;
      *(undefined8 *)(lVar1 + 4) = 0;
      *(undefined4 *)(lVar1 + 0x14) = 0;
      *puVar3 = 0;
      *(undefined8 *)(lVar1 + 0x58) = 0x3801000000000013;
      uVar4 = *puVar5;
      *(undefined8 *)(lVar1 + 0x60) = 0xffffffffffffffff;
      *(undefined8 *)(lVar1 + 0x68) = 0xffffffffffffffff;
      *(undefined8 *)(lVar1 + 0x30) = uVar4;
      uVar4 = *_DAT_0019c790;
      *(undefined8 *)(lVar2 + 0x20) = uVar4;
      *(undefined8 *)(lVar2 + 0x18) = uVar4;
      *(undefined8 *)(lVar2 + 0x10) = uVar4;
    }
  }
  return;
}

