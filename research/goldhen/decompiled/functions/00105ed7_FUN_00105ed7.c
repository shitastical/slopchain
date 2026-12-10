// FUN_00105ed7 @ 00105ed7
// undefined FUN_00105ed7()


char * FUN_00105ed7(char *param_1,int param_2)

{
  char *pcVar1;
  
  pcVar1 = (char *)0x0;
  for (; *param_1 != '\0'; param_1 = param_1 + 1) {
    if (*param_1 == param_2) {
      pcVar1 = param_1;
    }
  }
  return pcVar1;
}

