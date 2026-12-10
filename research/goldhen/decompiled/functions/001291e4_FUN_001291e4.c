// FUN_001291e4 @ 001291e4
// undefined FUN_001291e4()


char * FUN_001291e4(char *param_1)

{
  int iVar1;
  
  while( true ) {
    if (*param_1 == '\0') {
      return (char *)0x0;
    }
    iVar1 = (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._15_8_)();
    if (iVar1 == 0) break;
    param_1 = param_1 + 1;
  }
  return param_1;
}

