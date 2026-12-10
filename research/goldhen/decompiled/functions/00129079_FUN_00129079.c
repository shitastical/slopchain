// FUN_00129079 @ 00129079
// undefined FUN_00129079()


void FUN_00129079(long param_1,byte *param_2,long param_3)

{
  byte *pbVar1;
  char cVar2;
  int iVar3;
  long lVar4;
  bool bVar5;
  byte local_38 [16];
  
  pbVar1 = param_2 + param_3;
  iVar3 = 0x10;
  do {
    if (param_2 == pbVar1) {
      return;
    }
    if (iVar3 == 0x10) {
      (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(local_38,param_1 + 0xf0,0x10);
      FUN_00128b87(local_38,param_1);
      lVar4 = 0xf;
      do {
        cVar2 = *(char *)(param_1 + 0xf0 + lVar4);
        if (cVar2 != -1) {
          *(char *)(param_1 + 0xf0 + (long)(int)lVar4) = cVar2 + '\x01';
          break;
        }
        *(undefined1 *)(param_1 + 0xf0 + lVar4) = 0;
        bVar5 = lVar4 != 0;
        lVar4 = lVar4 + -1;
      } while (bVar5);
      iVar3 = 0;
    }
    lVar4 = (long)iVar3;
    iVar3 = iVar3 + 1;
    *param_2 = *param_2 ^ local_38[lVar4];
    param_2 = param_2 + 1;
  } while( true );
}

