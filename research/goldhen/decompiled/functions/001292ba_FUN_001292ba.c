// FUN_001292ba @ 001292ba
// undefined FUN_001292ba()


undefined1  [16] FUN_001292ba(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  undefined8 *puVar2;
  undefined1 auVar3 [16];
  
  for (puVar2 = *(undefined8 **)(param_1 + 0x10); puVar2 != (undefined8 *)0x0;
      puVar2 = (undefined8 *)*puVar2) {
    if (puVar2[1] != 0) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(puVar2[1],param_2);
      if (iVar1 == 0) break;
    }
  }
  auVar3._8_8_ = param_4;
  auVar3._0_8_ = puVar2;
  return auVar3;
}

