// FUN_001173bc @ 001173bc
// undefined FUN_001173bc()


undefined1 FUN_001173bc(undefined8 param_1)

{
  undefined1 uVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStack_48 [6];
  undefined8 uStack_30;
  undefined4 auStack_28 [8];
  
  bVar5 = 0;
  uStack_30 = 0x1173d3;
  FUN_0011ebe8(auStack_28,param_1);
  puVar3 = auStack_28;
  puVar4 = auStack_48;
  for (lVar2 = 8; lVar2 != 0; lVar2 = lVar2 + -1) {
    *puVar4 = *puVar3;
    puVar3 = puVar3 + (ulong)bVar5 * -2 + 1;
    puVar4 = puVar4 + (ulong)bVar5 * -2 + 1;
  }
  uVar1 = FUN_001171a0(1);
  return uVar1;
}

