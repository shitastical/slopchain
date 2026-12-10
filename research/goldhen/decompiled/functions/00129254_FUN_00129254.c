// FUN_00129254 @ 00129254
// undefined FUN_00129254()


char * FUN_00129254(long param_1,long param_2,long param_3,undefined4 param_4)

{
  char cVar1;
  long lVar2;
  char *pcVar3;
  char *pcVar4;
  ulong uVar5;
  
  lVar2 = 0;
  while( true ) {
    pcVar4 = (char *)(param_3 + lVar2);
    pcVar3 = (char *)(param_1 + lVar2);
    if (*pcVar4 == '\0') break;
    pcVar3 = (char *)(param_1 + lVar2);
    lVar2 = lVar2 + 1;
    if (*pcVar3 != *pcVar4) {
      return (char *)0x0;
    }
  }
  if (pcVar3 == (char *)0x0) {
    return (char *)0x0;
  }
  uVar5 = (ulong)(uint)(int)*pcVar3;
  pcVar4 = pcVar3;
  if ((*pcVar3 != ',') && (cVar1 = FUN_0012920b(uVar5), cVar1 == '\0')) {
    return (char *)0x0;
  }
  cVar1 = FUN_001291d2(uVar5 & 0xffffffff,&DAT_00188e5b);
  if (cVar1 == '\0') {
    *pcVar4 = '\0';
    pcVar3 = pcVar4 + 1;
  }
  *(undefined4 *)(param_2 + 0x20) = param_4;
  return pcVar3;
}

