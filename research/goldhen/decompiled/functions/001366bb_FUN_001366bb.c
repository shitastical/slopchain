// FUN_001366bb @ 001366bb
// undefined FUN_001366bb()


undefined4 FUN_001366bb(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  undefined4 uVar1;
  int iVar2;
  long lVar3;
  undefined4 *puVar4;
  undefined4 local_50 [16];
  
  puVar4 = local_50;
  for (lVar3 = 0xe; lVar3 != 0; lVar3 = lVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  uVar1 = FUN_00136100(param_1,param_2,param_3,param_4,local_50);
  iVar2 = FUN_001309f9(param_1);
  if (iVar2 == 0) {
    uVar1 = 0xffffffe7;
  }
  return uVar1;
}

