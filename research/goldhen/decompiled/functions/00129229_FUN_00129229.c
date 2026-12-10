// FUN_00129229 @ 00129229
// undefined FUN_00129229()


char * FUN_00129229(char *param_1)

{
  char cVar1;
  undefined *puVar2;
  undefined *extraout_RDX;
  
  puVar2 = &DAT_00188e55;
  while( true ) {
    if (*param_1 == '\0') {
      return (char *)0x0;
    }
    cVar1 = FUN_001291d2((int)*param_1,puVar2);
    if (cVar1 == '\0') break;
    param_1 = param_1 + 1;
    puVar2 = extraout_RDX;
  }
  return param_1;
}

