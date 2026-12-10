// FUN_001291d2 @ 001291d2
// undefined FUN_001291d2()


undefined1 FUN_001291d2(char param_1,char *param_2)

{
  char cVar1;
  
  do {
    cVar1 = *param_2;
    if (cVar1 == '\0') {
      return 0;
    }
    param_2 = param_2 + 1;
  } while (cVar1 != param_1);
  return 1;
}

