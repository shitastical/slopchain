// FUN_0012981c @ 0012981c
// undefined FUN_0012981c()


void FUN_0012981c(long *param_1)

{
  char *pcVar1;
  long lVar2;
  ulong uVar3;
  long lVar4;
  ulong uVar5;
  ulong uVar6;
  
LAB_00129820:
  do {
    FUN_001297ee(param_1);
    lVar2 = param_1[1];
    uVar3 = param_1[2];
    if ((((uVar3 <= lVar2 + 4U) || (lVar4 = *param_1, *(char *)(lVar4 + lVar2) != '<')) ||
        (*(char *)(lVar4 + 1 + lVar2) != '!')) ||
       ((*(char *)(lVar4 + 2 + lVar2) != '-' ||
        (uVar6 = lVar2 + 4U, *(char *)(lVar4 + 3 + lVar2) != '-')))) {
      uVar6 = lVar2 + 2;
      if (((uVar3 <= uVar6) || (lVar4 = *param_1, *(char *)(lVar4 + lVar2) != '<')) ||
         (*(char *)(lVar4 + 1 + lVar2) != '?')) {
        return;
      }
      do {
        uVar5 = uVar6 + 2;
        param_1[1] = uVar6;
        if (uVar3 < uVar5) goto LAB_00129820;
        pcVar1 = (char *)(lVar4 + uVar6);
        uVar6 = uVar6 + 1;
      } while ((*pcVar1 != '?') || (*(char *)(lVar4 + uVar6) != '>'));
      param_1[1] = uVar5;
      goto LAB_00129820;
    }
    do {
      uVar5 = uVar6;
      param_1[1] = uVar5;
      if (uVar3 < uVar5 + 3) goto LAB_00129820;
      uVar6 = uVar5 + 1;
    } while (((*(char *)(lVar4 + uVar5) != '-') || (*(char *)(lVar4 + 1 + uVar5) != '-')) ||
            (*(char *)(lVar4 + 2 + uVar5) != '>'));
    param_1[1] = uVar5 + 3;
  } while( true );
}

