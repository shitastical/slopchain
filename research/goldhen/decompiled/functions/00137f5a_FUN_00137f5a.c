// FUN_00137f5a @ 00137f5a
// undefined FUN_00137f5a()


void FUN_00137f5a(long *param_1)

{
  undefined8 *puVar1;
  long lVar2;
  undefined4 *puVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  byte bVar6;
  
  bVar6 = 0;
  if (*param_1 == 0) {
    puVar1 = (undefined8 *)FUN_0011c085(0x48);
    *param_1 = (long)puVar1;
    puVar3 = (undefined4 *)&stack0x00000008;
    puVar4 = puVar1 + 2;
    for (lVar2 = 0xe; lVar2 != 0; lVar2 = lVar2 + -1) {
      *(undefined4 *)puVar4 = *puVar3;
      puVar3 = puVar3 + (ulong)bVar6 * -2 + 1;
      puVar4 = (undefined8 *)((long)puVar4 + (ulong)bVar6 * -8 + 4);
    }
    *puVar1 = 0;
    puVar1[1] = 0;
  }
  else {
    if (*param_1 == param_1[1]) {
      puVar1 = (undefined8 *)FUN_0011c085(0x48);
      puVar4 = (undefined8 *)*param_1;
      param_1[1] = (long)puVar1;
      puVar3 = (undefined4 *)&stack0x00000008;
      puVar5 = puVar1 + 2;
      for (lVar2 = 0xe; lVar2 != 0; lVar2 = lVar2 + -1) {
        *(undefined4 *)puVar5 = *puVar3;
        puVar3 = puVar3 + (ulong)bVar6 * -2 + 1;
        puVar5 = (undefined8 *)((long)puVar5 + (ulong)bVar6 * -8 + 4);
      }
      *puVar1 = 0;
      puVar1[1] = puVar4;
      *puVar4 = puVar1;
      return;
    }
    puVar1 = (undefined8 *)FUN_0011c085(0x48);
    puVar4 = (undefined8 *)param_1[1];
    puVar3 = (undefined4 *)&stack0x00000008;
    puVar5 = puVar1 + 2;
    for (lVar2 = 0xe; lVar2 != 0; lVar2 = lVar2 + -1) {
      *(undefined4 *)puVar5 = *puVar3;
      puVar3 = puVar3 + (ulong)bVar6 * -2 + 1;
      puVar5 = (undefined8 *)((long)puVar5 + (ulong)bVar6 * -8 + 4);
    }
    *puVar1 = 0;
    puVar1[1] = puVar4;
    *puVar4 = puVar1;
  }
  param_1[1] = (long)puVar1;
  return;
}

