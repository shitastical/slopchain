// FUN_0018c934 @ 0018c934
// undefined FUN_0018c934()


bool FUN_0018c934(long param_1,undefined8 param_2)

{
  int iVar1;
  ulong uVar2;
  ulong uVar3;
  bool bVar4;
  
  uVar2 = (*(code *)0xf98944217b8b4400)();
  uVar3 = (*(code *)0xf98944217b8b4400)(param_2);
  bVar4 = false;
  if (uVar3 <= uVar2) {
    iVar1 = (*(code *)0x940f4024f9830000)(param_1 + (uVar2 - uVar3),param_2);
    bVar4 = iVar1 == 0;
  }
  return bVar4;
}

