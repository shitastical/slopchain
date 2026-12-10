// FUN_00129112 @ 00129112
// undefined FUN_00129112()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16]
FUN_00129112(char *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  char cVar1;
  int iVar2;
  ulong uVar3;
  char *pcVar4;
  char *pcVar5;
  long lVar6;
  undefined1 auVar7 [16];
  
  pcVar4 = param_1;
  for (; cVar1 = *param_1, cVar1 != '\0'; param_1 = param_1 + 1) {
    pcVar5 = param_1 + 1;
    if (cVar1 == '\"') {
      *pcVar4 = '\0';
      goto LAB_0012919a;
    }
    if (cVar1 == '\\') {
      uVar3 = 0;
      if (param_1[1] == 'u') {
        lVar6 = 0;
        do {
          iVar2 = (*ram0x0018a4d8)(param_1[lVar6 + 2]);
          if (iVar2 == 0) goto LAB_0012915b;
          lVar6 = lVar6 + 1;
        } while (lVar6 != 4);
        cVar1 = '?';
        param_1 = param_1 + 5;
      }
      else {
        while (param_1[1] != (&DAT_00183aa8)[uVar3 * 2]) {
          uVar3 = uVar3 + 1;
          if (uVar3 == 8) goto LAB_0012915b;
        }
        cVar1 = (&DAT_00183aa9)[(uVar3 & 0xffffffff) * 2];
        param_1 = pcVar5;
        if (cVar1 == '\0') break;
      }
    }
    *pcVar4 = cVar1;
    pcVar4 = pcVar4 + 1;
  }
LAB_0012915b:
  pcVar5 = (char *)0x0;
LAB_0012919a:
  auVar7._8_8_ = param_4;
  auVar7._0_8_ = pcVar5;
  return auVar7;
}

