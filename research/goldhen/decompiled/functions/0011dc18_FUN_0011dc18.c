// FUN_0011dc18 @ 0011dc18
// undefined FUN_0011dc18()


void FUN_0011dc18(undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined8 in_RAX;
  undefined4 *puVar2;
  
  puVar2 = (undefined4 *)FUN_0011c085(0x30);
  uVar1 = DAT_0018a948;
  *puVar2 = 0;
  *(undefined1 *)(puVar2 + 4) = 1;
  *(undefined8 *)(puVar2 + 6) = param_3;
  *(undefined8 *)(puVar2 + 8) = param_4;
  *(undefined8 *)(puVar2 + 10) = param_2;
  FUN_0011bd1f(uVar1,param_1,puVar2,in_RAX);
  return;
}

