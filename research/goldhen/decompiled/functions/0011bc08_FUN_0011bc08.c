// FUN_0011bc08 @ 0011bc08
// undefined FUN_0011bc08()


ulong FUN_0011bc08(char *param_1)

{
  char cVar1;
  ulong uVar2;
  
  uVar2 = 0x1505;
  if (param_1 != (char *)0x0) {
    while( true ) {
      cVar1 = *param_1;
      param_1 = param_1 + 1;
      if ((int)cVar1 == 0) break;
      uVar2 = uVar2 * 0x21 ^ (ulong)(uint)(int)cVar1;
    }
  }
  return uVar2;
}

