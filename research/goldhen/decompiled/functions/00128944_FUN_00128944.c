// FUN_00128944 @ 00128944
// undefined FUN_00128944()


undefined8 * FUN_00128944(undefined8 *param_1,undefined8 param_2)

{
  char cVar1;
  int iVar2;
  undefined8 *puVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  undefined8 *local_30 [2];
  
  cVar1 = FUN_001288de();
  puVar5 = (undefined8 *)0x0;
  if (cVar1 != '\0') {
    puVar3 = (undefined8 *)FUN_0011c085(0x18);
    FUN_001288ac(puVar3);
    local_30[0] = puVar3;
    iVar2 = FUN_0011be38(param_1[1],param_2,local_30);
    if (iVar2 == 0) {
      uVar4 = FUN_0011e5a2(param_2);
      puVar5 = local_30[0];
      uVar4 = FUN_00138cbb(DAT_0018a9c0,param_1[2],*param_1,s_FindWidgetByName_00185371,uVar4);
      *puVar5 = uVar4;
      puVar5 = local_30[0];
    }
  }
  return puVar5;
}

