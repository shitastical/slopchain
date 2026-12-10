// FUN_0011f7c8 @ 0011f7c8
// undefined FUN_0011f7c8()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0011f7c8(long param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  int iVar3;
  undefined8 *puVar4;
  undefined1 auStack_118 [264];
  
  puVar1 = DAT_0018aa08;
  if (param_1 != 0) {
    do {
      puVar4 = puVar1;
      if (puVar4 == (undefined8 *)0x0) {
        return;
      }
      iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (*(undefined8 *)puVar4[2],param_1);
      puVar1 = (undefined8 *)*puVar4;
    } while (iVar3 != 0);
    puVar1 = (undefined8 *)puVar4[1];
    if (puVar1 != (undefined8 *)0x0) {
      *puVar1 = (undefined8 *)*puVar4;
    }
    puVar2 = (undefined8 *)*puVar4;
    if (puVar2 != (undefined8 *)0x0) {
      puVar2[1] = puVar1;
    }
    if (DAT_0018aa08 == puVar4) {
      DAT_0018aa08 = puVar2;
    }
    if (DAT_0018aa10 == puVar4) {
      DAT_0018aa10 = (undefined8 *)puVar4[1];
    }
    if (*(long *)puVar4[2] != 0) {
      (*ram0x0018a690)();
    }
    if (puVar4[2] != 0) {
      FUN_0011c095();
    }
    FUN_0011c095(puVar4);
    DAT_0018aa00 = 1;
    FUN_0011f67e();
    (*ram0x0018a668)(auStack_118,0x100,s_Payload_removed_from_AutoRun_que_00187601);
    FUN_0011b1fb(4,auStack_118);
  }
  return;
}

