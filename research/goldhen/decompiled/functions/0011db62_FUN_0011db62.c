// FUN_0011db62 @ 0011db62
// undefined FUN_0011db62()


void FUN_0011db62(undefined8 param_1,undefined8 param_2,undefined4 param_3,undefined8 param_4,
                 undefined8 param_5,undefined8 param_6)

{
  undefined8 uVar1;
  undefined8 in_RAX;
  undefined4 *puVar2;
  
  puVar2 = (undefined4 *)FUN_0011c085(0x30);
  uVar1 = DAT_0018a948;
  *(undefined8 *)(puVar2 + 2) = param_2;
  *puVar2 = param_3;
  *(undefined1 *)(puVar2 + 4) = 1;
  *(undefined8 *)(puVar2 + 6) = param_5;
  *(undefined8 *)(puVar2 + 8) = param_6;
  *(undefined8 *)(puVar2 + 10) = param_4;
  FUN_0011bd1f(uVar1,param_1,puVar2,in_RAX);
  return;
}

