// FUN_0012972c @ 0012972c
// undefined FUN_0012972c()


char * FUN_0012972c(long param_1,undefined8 param_2,long *param_3)

{
  long lVar1;
  char *pcVar2;
  char *pcVar3;
  
  if (param_1 == 0) {
    param_1 = *param_3;
  }
  lVar1 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._48_8_)(param_1);
  pcVar3 = (char *)(param_1 + lVar1);
  if (*pcVar3 == '\0') {
    pcVar3 = (char *)0x0;
  }
  else {
    lVar1 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._40_8_)(pcVar3,param_2);
    pcVar2 = pcVar3 + lVar1;
    if (*pcVar2 != '\0') {
      *pcVar2 = '\0';
      pcVar2 = pcVar2 + 1;
    }
    *param_3 = (long)pcVar2;
  }
  return pcVar3;
}

